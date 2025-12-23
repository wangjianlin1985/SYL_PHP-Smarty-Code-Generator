object AddClassForm: TAddClassForm
  Left = 445
  Top = 175
  BorderStyle = bsDialog
  Caption = #28155#21152#31867
  ClientHeight = 218
  ClientWidth = 269
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 22
    Top = 32
    Width = 87
    Height = 13
    Caption = #31867#33521#25991#21517#31216':        '
  end
  object Label2: TLabel
    Left = 19
    Top = 96
    Width = 102
    Height = 13
    Caption = #20013#25991#21451#22909#21517#31216':         '
  end
  object Edt_ClassName: TEdit
    Left = 112
    Top = 29
    Width = 137
    Height = 21
    TabOrder = 0
  end
  object Edt_FriendName: TEdit
    Left = 112
    Top = 91
    Width = 137
    Height = 21
    TabOrder = 1
  end
  object Button1: TButton
    Left = 80
    Top = 152
    Width = 113
    Height = 25
    Caption = #30830#23450
    TabOrder = 2
    OnClick = Button1Click
  end
end
