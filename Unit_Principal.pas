unit Unit_Principal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Buttons;

type
  TForm1 = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    BitBtn1: TBitBtn;
    edtNumero1: TEdit;
    edtNumero2: TEdit;
    edtResultado: TEdit;
    cbTipoOperacao: TComboBox;
    Label4: TLabel;
    procedure BitBtn1Click(Sender: TObject);
    procedure edtNumero1KeyPress(Sender: TObject; var Key: Char);
    procedure FormCreate(Sender: TObject);
  private
    procedure Somar;
    procedure Subtrair;
    procedure Multiplicar;
    procedure Divisao;

    function Validar: Boolean;
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

{ TForm1 }

procedure TForm1.BitBtn1Click(Sender: TObject);
begin
  if not Validar then
    Exit;

  case cbTipoOperacao.ItemIndex of
    0: Self.Somar;
    1: Self.Subtrair;
    2: Self.Multiplicar;
    3: Self.Divisao;
  else
    ShowMessage('Nenhuma opção corresponde.');
  end;


//  Somar  0
//Subtrair 1
//Multiplicar  2
//Divisão 3
end;

procedure TForm1.Divisao;
var
  LNumero1: Double;
  LNumero2: Double;
  LResultado: Double;
begin
  LNumero1 := StrToFloat(edtNumero1.Text);
  LNumero2 := StrToFloat(edtNumero2.Text);

  LResultado := LNumero1 / LNumero2;

  edtResultado.Text := LResultado.ToString
end;

procedure TForm1.edtNumero1KeyPress(Sender: TObject; var Key: Char);
begin
  if not (Key in ['0'..'9', ',']) then
    Key := #0;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  cbTipoOperacao.ItemIndex := 0;
end;

procedure TForm1.Multiplicar;
var
  LNumero1: Double;
  LNumero2: Double;
  LResultado: Double;
begin
  LNumero1 := StrToFloat(edtNumero1.Text);
  LNumero2 := StrToFloat(edtNumero2.Text);

  LResultado := LNumero1 * LNumero2;

  edtResultado.Text := LResultado.ToString
end;

procedure TForm1.Somar;
var
  LNumero1: Double;
  LNumero2: Double;
  LResultado: Double;
begin
  LNumero1 := StrToFloat(edtNumero1.Text);
  LNumero2 := StrToFloat(edtNumero2.Text);

  LResultado := LNumero1 + LNumero2;

  edtResultado.Text := LResultado.ToString;
end;

procedure TForm1.Subtrair;
var
  LNumero1: Double;
  LNumero2: Double;
  LResultado: Double;
begin
  LNumero1 := StrToFloat(edtNumero1.Text);
  LNumero2 := StrToFloat(edtNumero2.Text);

  LResultado := LNumero1 - LNumero2;

  edtResultado.Text := LResultado.ToString
end;

function TForm1.Validar: Boolean;
begin
  Result := True;

  if Trim(edtNumero1.Text) = '' then
  begin
    Result := False;
    edtNumero1.SetFocus;
    ShowMessage('o campo número 1 é de preenchimento obrigatorio.');
    Exit;
  end;

  if Trim(edtNumero2.Text) = '' then
  begin
    Result := False;
    edtNumero2.SetFocus;
    ShowMessage('o campo número 2 é de preenchimento obrigatorio.');
    Exit;
  end;
end;

end.
