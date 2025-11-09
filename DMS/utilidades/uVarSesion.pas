unit uVarSesion;

interface

uses
  Windows, Messages, SysUtils, StrUtils, Variants, Classes,
  Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, DBClient;

// This unit contains a utility class called TStringy.
// It is intended to be used for processing a single string in complex ways.

{$M+}

type
  TVarSesion = class
  private
  published
    constructor Create();
  public
    Version: string;
    Usuario: string;
    NombreUsuario: string;
    Ciudad: string;
    IP: string;
    Orden: string;
    NroProducto: string;
    Guia: string;
    Sello: string;
    FechaIni: TDateTime;
    Host: string;
    FTP: string;
    Cliente: string;
    NombreCliente: string;
    Proceso: string;
    NombreProceso: string;
    CodigoContenedor: string;
    CodigoRFID: string;
    CodigoBolsa: string;
    GuiaProducto: string;
    ComprobanteRecibo: string;
    ScrachOff: string;
    VentaContado: string;
    CantSobrantes: Double;
    CantVerificados: Double;
    Gestion: boolean;
    EstadoCita:Double;
    Estado: string;
    ManejaToken: boolean;
    SedeOrigen: double;
    NombreCiudad: String;
    strIdentificacionMarcacion: string;
    LadoImp: string;
    CambiarPass: Boolean;
    Email: String;
    GP: String;
    CliNcodigo : Integer;
    ProCidentificacion: String;
    PrefijoBolsa: string;
    LongitudBolsa: Integer;
    Devolucion: string;
    LegFaltantes: string;
    Modificar : Boolean;
    Dedos_Enrolados: string;
    Nro_Produccion: string;
    ProdMultiples: string;
    CantMultiples: integer;
    Consulta  : String;
    Ejecutar  : Boolean;
    Filtrar   : Boolean;
    CdS       : TClientDataSet;
    TipoItems : string;
    DescItems : String;
    CiudadCargue: double;
    SQL_Qry   : String;
    DevolSobrantes: string;
    SinCita: Boolean;
    CiudadOrden: double;
    AceptaSobrantes: String;
    Nro_Preparacion: string;
    Particula: string;
    EsSobrante: Boolean;
    EstadoOrden: string;
    PreLegalizar : string;
    ValorVD : Double;
    CapturaFechasIdentica: string;
    Autorizado :Boolean;
    usuarioAutorizado: string;
    ObservacionAutoriza : string;
    OrdenesSinTratar: Boolean;
    Verificacion: Boolean;
    ManifiestosFuturos: string;
    ErrorRealce: string;
    RelCliPrc: double;
    NovedadRealce: boolean;
    MotErrBio: Double;
    ConsecutivoCargue: Double;
    VentaContadoObligatoria: string;
    ConfMotLegal: string;
    Contenedor: string;
    CodContrato: double;
    TipoSalidaCustodia: string;
    DocumentosLegalizados :String;
    IP_Entrada: string;
    IP_Salida: string;
    IP_Despacho: string;
    IP_PreLegalizacion: string;
    AntenaEntrada: string;
    AntenaSalida: string;
    AntenaDespacho: string;
    AntenaPrelegalizacion: string;
    NmbMenu: string;
    TulaMultiOrden: string;
    CiudadCobertura: Double;
    ManejaBoveda: string;
    NroPrdAnt: string;
    DetProducto: string;
    SubProductos: Boolean;
    ManejaScratchOff: Boolean;
    Dualidad: Boolean;
    DesagruparLegaliza : Boolean;
    LegalizarFechaEntrega : Boolean;
    TipoDistribucion : string;
    UbicacionPlataforma : string;
    IngresoDominio : Boolean;
    UsuarioDominio : string;
    Dominio : string;
    Timeout: Integer;
    IDSesion: Integer;
    DtmList:TList;
  end;

var
  VarSesion: TVarSesion;

implementation

constructor TVarSesion.Create();
begin
  Version := '';
  Usuario := '';
  NombreUsuario := '';
  Ciudad := '';
  IP := '';
  Orden := '';
  Guia := '';
  Sello := '';
  NroProducto := '';
  FechaIni := Now;
  Host := '';
  FTP := '';
  Cliente := '';
  NombreCliente := '';
  Proceso := '';
  NombreProceso := '';
  CodigoRFID := '';
  CodigoBolsa := '';
  CodigoContenedor := '';
  GuiaProducto := '';
  ComprobanteRecibo := '';
  ScrachOff := '';
  VentaContado := '';
  CantSobrantes := 0;
  CantVerificados := 0;
  Gestion  := False;
  EstadoCita := 23;
  Estado := '';
  ManejaToken := False;
  SedeOrigen := 0;
  NombreCiudad := '';
  strIdentificacionMarcacion := '';
  LadoImp := '';
  CambiarPass := False;
  Email := '';
  GP := '';
  CliNcodigo := 0;
  ProCidentificacion := '';
  PrefijoBolsa := '';
  LongitudBolsa := 0;
  Devolucion := 'N';
  LegFaltantes := '';
  Modificar := False;
  Dedos_Enrolados := '';
  Nro_Produccion := '';
  ProdMultiples := '';
  CantMultiples := 0;
  Consulta  := '';
  Ejecutar  := False;
  Filtrar   := False;
  CdS       := Nil;
  TipoItems := '';
  DescItems := '';
  CiudadCargue := 0;
  SQL_Qry   := '';
  DevolSobrantes := '';
  SinCita := False;
  CiudadOrden := 0;
  AceptaSobrantes := '';
  Nro_Preparacion := '';
  Particula := '';
  EsSobrante := False;
  EstadoOrden := '';
  prelegalizar := '';
  ValorVD := 0;
  CapturaFechasIdentica := '';
  Autorizado := False;
  usuarioAutorizado := '';
  ObservacionAutoriza := '';
  OrdenesSinTratar := False;
  Verificacion := False;
  ManifiestosFuturos := '';
  ErrorRealce := '';
  RelCliPrc := 0;
  NovedadRealce := False;
  MotErrBio := 170;
  ConsecutivoCargue := 0;
  VentaContadoObligatoria := 'N';
  ConfMotLegal := 'N';
  Contenedor := '';
  CodContrato := 0;
  TipoSalidaCustodia := '';
  DocumentosLegalizados := '';
  IP_Entrada := '';
  IP_Salida := '';
  IP_Despacho := '';
  IP_PreLegalizacion := '';
  AntenaEntrada := '';
  AntenaSalida := '';
  AntenaDespacho := '';
  AntenaPrelegalizacion := '';
  NmbMenu := '';
  TulaMultiOrden := '';
  CiudadCobertura := 0;
  ManejaBoveda := '';
  NroPrdAnt := '';
  DetProducto := '';
  SubProductos := False;
  ManejaScratchOff := False;
  DesagruparLegaliza := False;
  LegalizarFechaEntrega := False;
  TipoDistribucion := 'LOCAL';
  //UbicacionPlataforma := 'VIRTUAL';
  IngresoDominio := False;
  UsuarioDominio := '';
  Dominio := '';
  Timeout := 0;
  IDSesion := 0;
end;

{$M-}

end.
