unit FileOperate;

interface

 uses Windows,SysUtils,Classes,ShellApi;

type TFileOperate = class
  {从某个路径文件读取到字符串返回}
  class function GetFileContentString(filePath:string):string;
  {向指定路径写入指定内容的字符串}
  class procedure WriteFileContentString(dir:string;filePath:string;contentString:string);

   {向指定路径写入指定内容的字符串用utf-8格式}
  class procedure WriteFileContentStringWithUtf8(dir:string;filePath:string;contentString:string);

  //读取UTF-8格式的文件内容
  class function LoadUTF8File(AFileName: string): string;

  //写入UTF-8编码格式的文件
  class procedure SaveUTF8File(AContent:string;AFileName: string);

  //文件夹的复制
  class function CopyDir(SrcDir, DesDir: String): Boolean;

  {文件夹的复制}
  class function DoCopyDir(sDirName:String;sToDirName:String;flag:boolean):Boolean;
end;

implementation



 


{从某个路径文件读取到字符串返回}
class function TFileOperate.GetFileContentString(filePath:string):string;
var configFile: TextFile;
var fileContentString: string;
var oneLineString: string;
begin
  fileContentString := '';
  if FileExists(filePath) then
  begin
     AssignFile(configFile,filePath);
     Reset(configFile);
     while not Eof(configFile) do
     begin
       ReadLn(configFile,oneLineString);
       fileContentString := fileContentString + oneLineString + #13#10;
     end;
     CloseFile(configFile);
  end;
  Result := fileContentString;
end;



 {向指定路径写入指定内容的字符串用utf-8格式}
class procedure TFileOperate.WriteFileContentStringWithUtf8(dir:string;filePath:string;contentString:string);
var targetFile: TextFile;
begin

   //建立目录

  if not DirectoryExists(dir) then
  begin
    //mkdir(dir);
    forcedirectories(dir);
  end;

  self.SaveUTF8File(contentString,filePath);
 
end;


{向指定路径写入指定内容的字符串}
class procedure TFileOperate.WriteFileContentString(dir:string;filePath:string;contentString:string);
var targetFile: TextFile;
begin

   //建立目录

  if not DirectoryExists(dir) then
  begin
    //mkdir(dir);
    forcedirectories(dir);
  end;

  //self.SaveUTF8File(contentString,filePath);


  (*步骤1，将文件变量与外部文件联系。相当于为外部文件找了个“替身”*)
  AssignFile(targetFile,filePath);

  (*判断操作的文件是否存在，不存在则创建文件。*)
  if FileExists(filePath) then
    (*步骤2，打开文件，不过在打开前，最好进行文件是否存在的判断。*)
    //Append(targetFile)
    ReWrite(targetFile)
  else
    Rewrite(targetFile);
  try
    (*步骤3，对文件进行操作。*)
    Write(targetFile, contentString);
    Flush(targetFile);     //清空缓冲区，确保字符串已经写入文件之中。
  finally
    (*步骤4，关闭打开的文件，CloseFile常与try…finally搭配，用于回收资源 *)
    CloseFile(targetFile);
  end;
end;

//读取UTF-8格式的文件内容
class function TFileOperate.LoadUTF8File(AFileName: string): string;
var  ffileStream:TFileStream;
         fAnsiBytes: string;
         S: string;
begin
            ffileStream:=TFileStream.Create(AFileName,fmOpenRead);
            SetLength(S,ffileStream.Size);
            ffileStream.Read(S[1],Length(S));
            fAnsiBytes:= UTF8Decode(Copy(S,4,MaxInt));
            ffileStream.Free;
           Result:= fAnsiBytes;
end;

//写入UTF-8编码格式的文件
class procedure TFileOperate.SaveUTF8File(AContent:string;AFileName: string);
var ffileStream:TFileStream;
        futf8Bytes: string;
       S: string;
begin
       ffileStream:=TFileStream.Create(AFileName,fmCreate);
       futf8Bytes:= UTF8Encode(AContent);
       S:=#$EF#$BB#$BF; 
       ffileStream.Write(S[1],Length(S)); 
       ffileStream.Write(futf8Bytes[1],Length(futf8Bytes)); 
       ffileStream.Free;
end;

class function TFileOperate.CopyDir(SrcDir, DesDir: String): Boolean;
var
  ss: TSHFileOpStruct;
begin
  Result := False;
  if not DirectoryExists(SrcDir) then Exit;
  FillChar(ss, SizeOf(ss), 0);
  //ss.Wnd := Handle;
  SS.pFrom :=PChar(SrcDir + #0);
  ss.pTo := PChar(DesDir + #0);
  ss.wFunc := FO_COPY;
  ss.fFlags := FOF_SILENT or FOF_NOCONFIRMATION;
  Result := SHFileOperation(ss) = 0;
end;


{sDirName：源文件夹

sToDirName：目标文件夹

flag：目标文件已存在时的处理办法。TRUE则不覆盖并返回失败标记，FALSE则覆盖。
注：

此函数在覆盖拷贝时，我测试过文本文件可以覆盖，但是报表文件无法覆盖，其它文件我推断也无法覆盖}
class function TFileOperate.DoCopyDir(sDirName:String;sToDirName:String;flag:boolean):Boolean;
var
  F: TSearchRec;
  //hFindFile:Cardinal;
  t,tfile:String;
  sCurDir:String[255];
  FindFileData:WIN32_FIND_DATA;
begin
 //先保存当前目录
  sCurDir:=GetCurrentDir;
  ChDir(sDirName);
  F.FindHandle:=FindFirstFile('*.*',FindFileData);
  if F.FindHandle<>INVALID_HANDLE_VALUE then
  begin
    if not DirectoryExists(sToDirName) then //如果目录不存在
      ForceDirectories(sToDirName); //强迫建立目录
    repeat
      tfile:=FindFileData.cFileName;
      if (tfile='.') or (tfile='..') then
        Continue; //跳过两个目录标识
      if FindFileData.dwFileAttributes=FILE_ATTRIBUTE_DIRECTORY then
      begin
        t:=sToDirName+'\'+tfile;
        if not DirectoryExists(t) then
          ForceDirectories(t);
        if sDirName[Length(sDirName)]<>'\' then
          DoCopyDir(sDirName+'\'+tfile,t,false)
        else
          DoCopyDir(sDirName+tfile,sToDirName+tfile,false);
      end
      else
      begin
        t:=sToDirName+'\'+tFile;
        CopyFile(PChar(tfile),PChar(t),flag);
      end;
    until FindNextFile(F.FindHandle,FindFileData)=false;

    FindClose(F);
  end
  else
  begin
    ChDir(sCurDir);
    result:=false;
    exit;
  end;
  //回到原来的目录下
  ChDir(sCurDir);
  result:=true;
end;


end.
 