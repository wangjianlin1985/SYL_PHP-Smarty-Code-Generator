unit UProcParameter;

interface
uses Classes,ADODB,Contnrs;
type
  {$M+}
  TProcParameter=class(TPersistent)
  private
    FName:WideString;
    FDataType:TDataType;
    FDirection:TParameterDirection;
    FSize:Integer;
    FValue:OleVariant;
  published
    property Name:WideString read FName write FName;
    property DataType:TDataType read FDataType write FDataType;
    property Direction:TParameterDirection read FDirection write FDirection;
    property Size:Integer read FSize write FSize;
    property Value:OleVariant read FValue write FValue;
  public
    constructor Create;overload;
    constructor Create(aName: WideString; aDataType: TDataType; aValue: OleVariant;aDirection: TParameterDirection=pdInput; aSize: Integer=0);overload;
  end;
  TProcParameters=class(TObjectList)
  public
    procedure AddParameter(aParameter:TProcParameter);
    function GetParameter(index:Integer):TProcParameter;overload;
    function GetParameter(paraName:string):TProcParameter;overload;
  end;
  {$M-}
implementation

{ TProcParameters }

procedure TProcParameters.AddParameter(aParameter: TProcParameter);
begin
  Self.Add(aParameter);
end;

function TProcParameters.GetParameter(index: Integer): TProcParameter;
begin
  Result:=(GetItem(index) as TProcParameter);
end;

function TProcParameters.GetParameter(paraName: string): TProcParameter;
var
  i:Integer;
  aParam:TProcParameter;
begin
  Result:=nil;
  for i:=0 to Count-1 do
  begin
    aParam:=GetParameter(i);
    if aParam.FName=paraName then
    begin
      Result:=aParam;
      Exit;
    end;
  end;
end;

{ TProcParameter }

constructor TProcParameter.Create;
begin
  inherited Create;
end;

constructor TProcParameter.Create(aName: WideString; aDataType: TDataType; aValue: OleVariant;aDirection: TParameterDirection=pdInput; aSize: Integer=0);
begin
  inherited Create;
  FName:=aName;
  FDataType:=aDataType;
  FDirection:=aDirection;
  FSize:=aSize;
  FValue:=aValue;
end;

end.
