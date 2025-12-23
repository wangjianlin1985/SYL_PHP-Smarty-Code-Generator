object UpdateClassForm: TUpdateClassForm
  Left = 251
  Top = 150
  BorderStyle = bsDialog
  Caption = #31867#26356#26032
  ClientHeight = 214
  ClientWidth = 271
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 20
    Top = 32
    Width = 84
    Height = 13
    Caption = #31867#33521#25991#21517#31216':       '
  end
  object Label2: TLabel
    Left = 15
    Top = 96
    Width = 99
    Height = 13
    Caption = #20013#25991#21451#22909#21517#31216':        '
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
