object frmDetails: TfrmDetails
  Left = 0
  Top = 0
  Caption = 'Customer Details'
  ClientHeight = 357
  ClientWidth = 663
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object memDetails: TMemo
    Left = 0
    Top = 0
    Width = 665
    Height = 349
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Tahoma'
    Font.Style = []
    Lines.Strings = (
      
        '                                            Customer Details Bel' +
        'ow'
      '==========================================================')
    ParentFont = False
    TabOrder = 0
  end
  object Button1: TButton
    Left = 0
    Top = 335
    Width = 529
    Height = 25
    Caption = 'Close'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    OnClick = Button1Click
  end
  object btnBack: TButton
    Left = 520
    Top = 336
    Width = 145
    Height = 25
    Caption = 'Back'
    TabOrder = 2
    OnClick = btnBackClick
  end
end
