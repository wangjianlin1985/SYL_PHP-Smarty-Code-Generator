unit Member;

interface

type TMember = class
  private
     memberId:integer;
     projectId:integer;
     classId:integer;
     memberName:string;
     memberType:string;
     memberLength: integer;
     memberIsPri: integer;
     memberComment:string;
     memberIsMust:integer;
     memberIsInteger:integer;
     memberIsFloat:integer;
     queryFlag:integer;
     memberIsDisplay:integer;
     memberQueryDisplay: integer;
  public
    constructor Create();reintroduce;
    procedure setMemberId(memberId:integer);
    function getMemberId():integer;
    procedure setProjectId(projectId:integer);
    function getProjectId():integer;
    procedure setClassId(classId:integer);
    function getClassId():integer;
    procedure setMemberName(memberName:string);
    function getMemberName():string;
    procedure setMemberType(memberType:string);
    function getMemberType():string;
    procedure setMemberLength(memberLength: integer);
    function getMemberLength():integer;
    procedure setMemberIsPri(memberIsPri: integer);
    function getMemberIsPri():integer;
    procedure setMemberComment(memberComment:string);
    function getMemberComment():string;
    procedure setMemberIsMust(memberIsMust:integer);
    function getMemberIsMust():integer;
    procedure setMemberIsInteger(memberIsInteger:integer);
    function getMemberIsInteger():integer;
    procedure setMemberIsFloat(memberIsFloat:integer);
    function getMemberIsFloat():integer;
    procedure setQueryFlag(queryFlag:integer);
    function getQueryFlag():integer;
    procedure setMemberIsDisplay(memberIsDisplay:integer);
    function getMemberIsDisplay():integer;
    procedure setMemberQueryDisplay(memberQueryDisplay: integer);
    function getMemberQueryDisplay():integer;

end;

implementation

//构造方法，初始化值
constructor TMember.Create();
begin
  inherited Create;
  self.memberId := 0;
  self.projectId := 0;
  self.classId := 0;
  self.memberName := '';
  self.memberType := '';
  self.memberLength := 0;
  self.memberComment := '';
  self.memberIsMust := 0;
  self.memberIsInteger := 0;
  self.memberIsFloat := 0;
  self.queryFlag := 0;
  self.memberIsPri := 0;
  self.memberIsDisplay := 0;
  self.memberQueryDisplay := 1;
end;

{下面是set和get方法}
procedure TMember.setMemberId(memberId:integer);
begin
  self.memberId := memberId;
end;
function TMember.getMemberId():integer;
begin
  Result := self.memberId;
end;

procedure TMember.setProjectId(projectId:integer);
begin
  self.projectId := projectId;
end;
function TMember.getProjectId():integer;
begin
  Result := self.projectId;
end;

procedure TMember.setClassId(classId:integer);
begin
  self.classId := classId;
end;

function TMember.getClassId():integer;
begin
  Result := classId;
end;

procedure TMember.setMemberName(memberName:string);
begin
  self.memberName := memberName;
end;

function TMember.getMemberName():string;
begin
  Result := self.memberName;
end;

procedure TMember.setMemberType(memberType:string);
begin
  self.memberType := memberType;
end;

function TMember.getMemberType():string;
begin
  Result := self.memberType;
end;

procedure TMember.setMemberLength(memberLength: integer);
begin
  self.memberLength := memberLength;
end;

function TMember.getMemberLength():integer;
begin
  Result := self.memberLength;
end;

procedure TMember.setMemberIsPri(memberIsPri: integer);
begin
  self.memberIsPri := memberIsPri;
end;

function TMember.getMemberIsPri():integer;
begin
  Result := memberIsPri;
end;


procedure TMember.setMemberComment(memberComment:string);
begin
  self.memberComment := memberComment;
end;

function TMember.getMemberComment():string;
begin
  Result := self.memberComment;
end;

procedure TMember.setMemberIsMust(memberIsMust:integer);
begin
  self.memberIsMust := memberIsMust;
end;

function TMember.getMemberIsMust():integer;
begin
  Result := memberIsMust;
end;

procedure TMember.setMemberIsInteger(memberIsInteger:integer);
begin
  self.memberIsInteger := memberIsInteger;
end;

function TMember.getMemberIsInteger():integer;
begin
  Result := memberIsInteger;
end;

procedure TMember.setMemberIsFloat(memberIsFloat:integer);
begin
  self.memberIsFloat := memberIsFloat;
end;

function TMember.getMemberIsFloat():integer;
begin
  Result := memberIsFloat;
end;

procedure TMember.setQueryFlag(queryFlag:integer);
begin
  self.queryFlag := queryFlag;
end;

function TMember.getQueryFlag():integer;
begin
  Result := self.queryFlag;
end;

procedure TMember.setMemberIsDisplay(memberIsDisplay:integer);
begin
  self.memberIsDisplay := memberIsDisplay;
end;

function TMember.getMemberIsDisplay():integer;
begin
  Result := self.memberIsDisplay;
end;

procedure TMember.setMemberQueryDisplay(memberQueryDisplay: integer);
begin
  self.memberQueryDisplay := memberQueryDisplay;
end;

function TMember.getMemberQueryDisplay():integer;
begin
  Result := self.memberQueryDisplay;
end;


end.
 