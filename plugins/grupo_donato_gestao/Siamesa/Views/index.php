<?php
$unidades_options = [];
foreach ($unidades_dropdown as $id => $text) {
    $unidades_options[] = ["id" => $id, "text" => $text];
}
$unidades_contexto_options = [];
foreach ($unidades_contexto_dropdown as $slug => $text) {
    $unidades_contexto_options[] = ["id" => $slug, "text" => $text];
}
$unidade_atual_slug = $unidade_atual->slug ?? "sao_bernardo_do_campo";
$dashboard_periodo = $dashboard_periodo ?? ["mes" => (int) date("m"), "ano" => (int) date("Y")];
$dashboard_mes = (int) ($dashboard_periodo["mes"] ?? date("m"));
$dashboard_ano = (int) ($dashboard_periodo["ano"] ?? date("Y"));
$dashboard_mes_options = [
    1 => "Janeiro",
    2 => "Fevereiro",
    3 => "Março",
    4 => "Abril",
    5 => "Maio",
    6 => "Junho",
    7 => "Julho",
    8 => "Agosto",
    9 => "Setembro",
    10 => "Outubro",
    11 => "Novembro",
    12 => "Dezembro"
];
$dashboard_ano_options = [];
for ($ano = (int) date("Y") - 3; $ano <= (int) date("Y") + 2; $ano++) {
    $dashboard_ano_options[$ano] = $ano;
}
$dashboard_ano_options[$dashboard_ano] = $dashboard_ano;
ksort($dashboard_ano_options);
$siamesa_tab_targets = [
    "dashboard" => "#bombeiros-tab-dashboard",
    "alunos" => "#bombeiros-tab-alunos",
    "cancelados" => "#bombeiros-tab-cancelados",
    "concluidos" => "#bombeiros-tab-concluidos",
    "responsaveis" => "#bombeiros-tab-responsaveis",
    "presenca" => "#bombeiros-tab-presenca",
    "pagamentos" => "#bombeiros-tab-pagamentos",
    "financeiro" => "#bombeiros-tab-financeiro",
    "custos" => "#bombeiros-tab-custos",
    "materiais" => "#bombeiros-tab-materiais",
    "leads" => "#bombeiros-tab-leads",
    "mensagens" => "#bombeiros-tab-mensagens",
    "unidades" => "#bombeiros-tab-unidades"
];
$siamesa_section_labels = [
    "dashboard" => "Dashboard",
    "alunos" => "Alunos",
    "cancelados" => "Cancelados",
    "concluidos" => "Concluídos",
    "responsaveis" => "Responsáveis",
    "presenca" => "Presença",
    "pagamentos" => "Pagamentos",
    "financeiro" => "Financeiro",
    "custos" => "Custos",
    "materiais" => "Materiais",
    "leads" => "Leads palestra",
    "mensagens" => "Mensagens",
    "unidades" => "Unidades"
];
$siamesa_active_tab = $siamesa_active_tab ?? "dashboard";
if (!isset($siamesa_tab_targets[$siamesa_active_tab])) {
    $siamesa_active_tab = "dashboard";
}
$siamesa_active_tab_target = $siamesa_tab_targets[$siamesa_active_tab];
$siamesa_pane_class = function ($tab) use ($siamesa_active_tab) {
    return "tab-pane fade" . ($tab === $siamesa_active_tab ? " show active" : "");
};
$dashboard_resultado = (float) ($dashboard_resumo["resultado_operacional"] ?? 0);
$dashboard_resultado_class = $dashboard_resultado > 0 ? "bg-success" : ($dashboard_resultado < 0 ? "bg-danger" : "bg-info");
$dashboard_resultado_icon = $dashboard_resultado >= 0 ? "trending-up" : "trending-down";
$dashboard_resultado_label = $dashboard_resultado > 0 ? "Lucro" : ($dashboard_resultado < 0 ? "Déficit" : "Equilíbrio");
?>

<style>
    .siamesa-mobile-section-nav {
        display: none;
    }

    .siamesa-mobile-filter-panel {
        display: none;
    }

    .siamesa-mobile-ready .dtr-details {
        width: 100%;
    }

    .siamesa-mobile-ready .dtr-details .dtr-title {
        display: block;
        font-weight: 600;
        margin-bottom: 2px;
    }

    .siamesa-mobile-ready .dtr-data,
    .siamesa-mobile-ready pre,
    .siamesa-mobile-ready code {
        overflow-wrap: anywhere;
        word-break: break-word;
    }

    .siamesa-mobile-ready pre {
        white-space: pre-wrap;
    }

    .siamesa-mobile-ready .action-option,
    .siamesa-mobile-ready td.option a,
    .siamesa-mobile-ready td.option .btn {
        align-items: center;
        display: inline-flex;
        justify-content: center;
        min-height: 36px;
        min-width: 36px;
    }

    @media (max-width: 767.98px) {
        .siamesa-mobile-ready .page-title {
            padding: 14px 15px;
        }

        .siamesa-mobile-ready .page-title h1 {
            font-size: 20px;
            line-height: 1.25;
            margin-bottom: 10px;
        }

        .siamesa-mobile-ready .page-title h4 {
            font-size: 17px;
            line-height: 1.3;
        }

        .siamesa-mobile-ready .title-button-group {
            clear: both;
            display: flex;
            flex-direction: column;
            float: none !important;
            gap: 8px;
            width: 100%;
        }

        .siamesa-mobile-ready .title-button-group .btn,
        .siamesa-mobile-ready .title-button-group a.btn {
            justify-content: center;
            margin-left: 0 !important;
            width: 100%;
        }

        .siamesa-mobile-section-nav {
            display: block;
        }

        .siamesa-mobile-filter-panel {
            background: rgba(127, 127, 127, 0.06);
            border-bottom: 1px solid rgba(127, 127, 127, 0.18);
            display: block;
        }

        .siamesa-mobile-filter-panel .btn,
        .siamesa-mobile-filter-panel .form-control {
            width: 100%;
        }

        .siamesa-mobile-filter-actions {
            display: grid;
            gap: 8px;
            grid-template-columns: 1fr;
        }

        .siamesa-mobile-ready .p20 {
            padding: 15px !important;
        }

        .siamesa-mobile-ready .row > [class*="col-"] {
            margin-bottom: 10px;
        }

        .siamesa-mobile-ready .dashboard-icon-widget .card-body {
            align-items: center;
            display: flex;
            min-height: auto;
        }

        .siamesa-mobile-ready .dashboard-icon-widget .widget-details h1 {
            font-size: 20px;
            line-height: 1.2;
            overflow-wrap: anywhere;
        }

        .siamesa-mobile-ready .filter-section-flex-row,
        .siamesa-mobile-ready .filter-section-left,
        .siamesa-mobile-ready .filter-section-right {
            display: block !important;
            width: 100% !important;
        }

        .siamesa-mobile-ready .filter-item-box {
            margin: 0 0 8px !important;
            width: 100% !important;
        }

        .siamesa-mobile-ready .filter-item-box .btn,
        .siamesa-mobile-ready .filter-item-box .form-control,
        .siamesa-mobile-ready .filter-item-box .select2-container {
            width: 100% !important;
        }

        .siamesa-mobile-ready .dataTables_filter,
        .siamesa-mobile-ready .dt-search {
            text-align: left;
            width: 100%;
        }

        .siamesa-mobile-ready .dataTables_filter input,
        .siamesa-mobile-ready .dt-search input {
            margin-left: 0 !important;
            width: 100% !important;
        }

        .siamesa-mobile-ready .dataTables_info,
        .siamesa-mobile-ready .dataTables_length,
        .siamesa-mobile-ready .dataTables_paginate,
        .siamesa-mobile-ready .dt-buttons {
            float: none !important;
            margin-top: 8px;
            text-align: left;
            width: 100%;
        }

        .siamesa-mobile-ready table.dataTable > tbody > tr > td {
            overflow-wrap: anywhere;
            white-space: normal;
        }

        .siamesa-mobile-ready table.dataTable td.option {
            min-width: 44px;
            white-space: normal;
        }

        .siamesa-mobile-ready #bombeiros-pagamentos-table th.option,
        .siamesa-mobile-ready #bombeiros-pagamentos-table td.option {
            min-width: 128px;
            width: 128px !important;
        }

        .siamesa-mobile-ready #bombeiros-pagamentos-table td.option .btn {
            font-size: 12px;
            margin: 3px 0 0 !important;
            padding-left: 6px;
            padding-right: 6px;
            width: 100%;
        }

        .siamesa-mobile-ready #bombeiros-presenca-form thead {
            display: none;
        }

        .siamesa-mobile-ready #bombeiros-presenca-form tr {
            border-bottom: 1px solid rgba(127, 127, 127, 0.18);
            display: block;
            padding: 10px 0;
        }

        .siamesa-mobile-ready #bombeiros-presenca-form td,
        .siamesa-mobile-ready #bombeiros-presenca-form th {
            display: block;
            text-align: left !important;
            width: 100%;
        }

        .siamesa-mobile-ready #bombeiros-presenca-form td label {
            border: 1px solid rgba(127, 127, 127, 0.22);
            border-radius: 6px;
            display: block;
            margin: 8px 0 0 !important;
            padding: 8px 10px;
        }

        .siamesa-mobile-ready #bombeiros-carregar-chamada,
        .siamesa-mobile-ready #bombeiros-presenca-form button[type="submit"] {
            width: 100%;
        }

        #ajaxModal .modal-dialog {
            height: 100dvh;
            margin: 0;
            max-width: none;
            width: 100%;
        }

        #ajaxModal .modal-content {
            border-radius: 0;
            min-height: 100dvh;
        }

        #ajaxModal .modal-body {
            max-height: calc(100dvh - 120px);
            overflow-y: auto;
            padding: 15px;
        }

        #ajaxModal .modal-footer {
            background: var(--bs-body-bg, #fff);
            bottom: 0;
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            position: sticky;
        }

        #ajaxModal .modal-footer .btn {
            flex: 1 1 120px;
        }

        #ajaxModal .btn {
            white-space: normal;
        }

        #ajaxModal .form-group .row > [class*="col-md-"],
        #ajaxModal .form-group .row > label[class*="col-md-"] {
            margin-bottom: 8px;
        }
    }
</style>

<div id="page-content" class="page-wrapper clearfix siamesa-mobile-ready siamesa-operacional-page">
    <div class="card">
        <div class="page-title clearfix">
            <h1>SIAMESA Operacional</h1>
            <div class="title-button-group skip-dropdown-migration">
                <?php
                echo modal_anchor(get_uri("siamesa_gerencial_plugin/importar_modal_form"), "<i data-feather='upload' class='icon-16'></i> Importar", ["class" => "btn btn-default", "title" => "Importar planilha"]);
                echo modal_anchor(get_uri("siamesa_gerencial_plugin/unidade_modal_form"), "<i data-feather='map-pin' class='icon-16'></i> Nova unidade", ["class" => "btn btn-default", "title" => "Nova unidade"]);
                echo modal_anchor(get_uri("siamesa_gerencial_plugin/aluno_modal_form"), "<i data-feather='plus-circle' class='icon-16'></i> Novo aluno", ["class" => "btn btn-default", "title" => "Novo aluno"]);
                echo anchor(get_uri("matricula-online/" . $unidade_atual_slug), "<i data-feather='link' class='icon-16'></i> Link telemarketing", ["id" => "siamesa-link-matricula-publica", "class" => "btn btn-default", "target" => "_blank", "rel" => "noopener", "title" => "Abrir link público de matrícula"]);
                ?>
            </div>
        </div>

        <div class="p20 border-bottom">
            <div class="row align-items-end">
                <div class="col-md-5">
                    <label for="siamesa-unidade-contexto">Unidade</label>
                    <?php
                    echo form_dropdown("unidade_slug", $unidades_contexto_dropdown, $unidade_atual_slug, [
                        "id" => "siamesa-unidade-contexto",
                        "class" => "form-control"
                    ]);
                    ?>
                </div>
                <div class="col-md-7">
                    <div class="text-off">Contexto ativo: <strong id="siamesa-unidade-atual"><?php echo esc($unidade_atual->nome_unidade ?? "Sao Bernardo do Campo"); ?></strong></div>
                    <div class="text-off">slug: <code id="siamesa-unidade-slug"><?php echo esc($unidade_atual_slug); ?></code></div>
                </div>
            </div>
        </div>

        <div class="siamesa-mobile-section-nav p15 border-bottom">
            <label for="siamesa-mobile-section-selector">Seção</label>
            <select id="siamesa-mobile-section-selector" class="form-control">
                <?php foreach ($siamesa_section_labels as $tab => $label): ?>
                    <option value="<?php echo esc($siamesa_tab_targets[$tab], "attr"); ?>" <?php echo $tab === $siamesa_active_tab ? "selected" : ""; ?>><?php echo esc($label); ?></option>
                <?php endforeach; ?>
            </select>
        </div>

        <div class="tab-content">
            <div role="tabpanel" class="<?php echo $siamesa_pane_class("dashboard"); ?>" id="bombeiros-tab-dashboard">
                <div class="p20">
                    <div class="row align-items-end mb15">
                        <div class="col-md-3 col-sm-6">
                            <label for="siamesa-dashboard-mes">Mês</label>
                            <?php
                            echo form_dropdown("dashboard_mes", $dashboard_mes_options, $dashboard_mes, [
                                "id" => "siamesa-dashboard-mes",
                                "class" => "form-control"
                            ]);
                            ?>
                        </div>
                        <div class="col-md-2 col-sm-6">
                            <label for="siamesa-dashboard-ano">Ano</label>
                            <?php
                            echo form_dropdown("dashboard_ano", $dashboard_ano_options, $dashboard_ano, [
                                "id" => "siamesa-dashboard-ano",
                                "class" => "form-control"
                            ]);
                            ?>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-3 col-sm-6">
                            <div class="card dashboard-icon-widget">
                                <div class="card-body">
                                    <div class="widget-icon bg-primary"><i data-feather="users" class="icon"></i></div>
                                    <div class="widget-details">
                                        <h1><?php echo (int) $dashboard_resumo["alunos_ativos"]; ?></h1>
                                        <span>Alunos ativos</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3 col-sm-6">
                            <div class="card dashboard-icon-widget">
                                <div class="card-body">
                                    <div class="widget-icon bg-secondary"><i data-feather="user-x" class="icon"></i></div>
                                    <div class="widget-details">
                                        <h1><?php echo (int) $dashboard_resumo["alunos_cancelados"]; ?></h1>
                                        <span>Cancelados</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3 col-sm-6">
                            <div class="card dashboard-icon-widget">
                                <div class="card-body">
                                    <div class="widget-icon bg-info"><i data-feather="award" class="icon"></i></div>
                                    <div class="widget-details">
                                        <h1><?php echo (int) $dashboard_resumo["alunos_concluidos"]; ?></h1>
                                        <span>Concluídos</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3 col-sm-6">
                            <div class="card dashboard-icon-widget">
                                <div class="card-body">
                                    <div class="widget-icon bg-success"><i data-feather="check-circle" class="icon"></i></div>
                                    <div class="widget-details">
                                        <h1><?php echo to_currency($dashboard_resumo["mensalidades_pagas"], "R$"); ?></h1>
                                        <span>Mensalidades pagas</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3 col-sm-6">
                            <div class="card dashboard-icon-widget">
                                <div class="card-body">
                                    <div class="widget-icon bg-warning"><i data-feather="clock" class="icon"></i></div>
                                    <div class="widget-details">
                                        <h1><?php echo to_currency($dashboard_resumo["mensalidades_pendentes"], "R$"); ?></h1>
                                        <span>Mensalidades pendentes</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row mt15">
                        <div class="col-md-3 col-sm-6">
                            <div class="card dashboard-icon-widget">
                                <div class="card-body">
                                    <div class="widget-icon bg-primary"><i data-feather="dollar-sign" class="icon"></i></div>
                                    <div class="widget-details">
                                        <h1><?php echo to_currency($dashboard_resumo["faturamento_total"] ?? 0, "R$"); ?></h1>
                                        <span>Faturamento</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3 col-sm-6">
                            <div class="card dashboard-icon-widget">
                                <div class="card-body">
                                    <div class="widget-icon bg-danger"><i data-feather="trending-down" class="icon"></i></div>
                                    <div class="widget-details">
                                        <h1><?php echo to_currency($dashboard_resumo["custos_total"] ?? 0, "R$"); ?></h1>
                                        <span>Custos</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3 col-sm-6">
                            <div class="card dashboard-icon-widget">
                                <div class="card-body">
                                    <div class="widget-icon <?php echo $dashboard_resultado_class; ?>"><i data-feather="<?php echo $dashboard_resultado_icon; ?>" class="icon"></i></div>
                                    <div class="widget-details">
                                        <h1><?php echo to_currency(abs($dashboard_resultado), "R$"); ?></h1>
                                        <span><?php echo $dashboard_resultado_label; ?></span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3 col-sm-6">
                            <div class="card dashboard-icon-widget">
                                <div class="card-body">
                                    <div class="widget-icon bg-info"><i data-feather="percent" class="icon"></i></div>
                                    <div class="widget-details">
                                        <h1><?php echo number_format((float) ($dashboard_resumo["percentual_custos"] ?? 0), 1, ",", "."); ?>%</h1>
                                        <span>Custo/Faturamento</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row mt15">
                        <div class="col-md-3 col-sm-6">
                            <div class="card dashboard-icon-widget">
                                <div class="card-body">
                                    <div class="widget-icon bg-info"><i data-feather="package" class="icon"></i></div>
                                    <div class="widget-details">
                                        <h1><?php echo (int) $dashboard_resumo["pendencia_uniforme"]; ?></h1>
                                        <span>Pendência uniforme</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3 col-sm-6">
                            <div class="card dashboard-icon-widget">
                                <div class="card-body">
                                    <div class="widget-icon bg-info"><i data-feather="book-open" class="icon"></i></div>
                                    <div class="widget-details">
                                        <h1><?php echo (int) $dashboard_resumo["pendencia_material_01"]; ?></h1>
                                        <span>Pendência material 01</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3 col-sm-6">
                            <div class="card dashboard-icon-widget">
                                <div class="card-body">
                                    <div class="widget-icon bg-info"><i data-feather="book" class="icon"></i></div>
                                    <div class="widget-details">
                                        <h1><?php echo (int) $dashboard_resumo["pendencia_material_02"]; ?></h1>
                                        <span>Pendência material 02</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3 col-sm-6">
                            <div class="card dashboard-icon-widget">
                                <div class="card-body">
                                    <div class="widget-icon bg-danger"><i data-feather="x-circle" class="icon"></i></div>
                                    <div class="widget-details">
                                        <h1><?php echo (int) $dashboard_resumo["faltas"]; ?></h1>
                                        <span>Faltas registradas</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row mt15">
                        <div class="col-md-3 col-sm-6">
                            <div class="card dashboard-icon-widget">
                                <div class="card-body">
                                    <div class="widget-icon bg-success"><i data-feather="check-square" class="icon"></i></div>
                                    <div class="widget-details">
                                        <h1><?php echo (int) $dashboard_resumo["presencas"]; ?></h1>
                                        <span>Presenças registradas</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3 col-sm-6">
                            <div class="card dashboard-icon-widget">
                                <div class="card-body">
                                    <div class="widget-icon bg-primary"><i data-feather="radio" class="icon"></i></div>
                                    <div class="widget-details">
                                        <h1><?php echo (int) $dashboard_resumo["leads_palestra"]; ?></h1>
                                        <span>Leads/palestra</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3 col-sm-6">
                            <div class="card dashboard-icon-widget">
                                <div class="card-body">
                                    <div class="widget-icon bg-success"><i data-feather="user-check" class="icon"></i></div>
                                    <div class="widget-details">
                                        <h1><?php echo (int) $dashboard_resumo["leads_matriculados"]; ?></h1>
                                        <span>Leads matriculados</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3 col-sm-6">
                            <div class="card dashboard-icon-widget">
                                <div class="card-body">
                                    <div class="widget-icon bg-warning"><i data-feather="percent" class="icon"></i></div>
                                    <div class="widget-details">
                                        <h1><?php echo number_format((float) $dashboard_resumo["taxa_conversao_palestra"], 1, ",", "."); ?>%</h1>
                                        <span>Conversão palestra</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3 col-sm-6">
                            <div class="card dashboard-icon-widget">
                                <div class="card-body">
                                    <div class="widget-icon bg-danger"><i data-feather="alert-triangle" class="icon"></i></div>
                                    <div class="widget-details">
                                        <h1><?php echo (int) $dashboard_resumo["inadimplentes"]; ?></h1>
                                        <span>Inadimplentes</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <?php
                    $qualidade_alertas = array_filter($qualidade_resumo, function ($total) {
                        return (int) $total > 0;
                    });
                    ?>
                    <div class="mt20 pt15 border-top">
                        <div class="d-flex flex-wrap align-items-center gap-2">
                            <div class="text-off me-2">
                                <i data-feather="info" class="icon-16"></i>
                                <strong>Obs. de qualidade dos dados</strong>
                            </div>
                            <?php if ($qualidade_alertas): ?>
                                <?php foreach ($qualidade_alertas as $label => $total): ?>
                                    <span class="badge bg-warning"><?php echo esc($label); ?>: <?php echo (int) $total; ?></span>
                                <?php endforeach; ?>
                            <?php else: ?>
                                <span class="badge bg-success">Sem alertas</span>
                            <?php endif; ?>
                        </div>
                    </div>
                </div>
            </div>

            <div role="tabpanel" class="<?php echo $siamesa_pane_class("alunos"); ?>" id="bombeiros-tab-alunos">
                <div class="table-responsive">
                    <table id="bombeiros-alunos-table" class="display" cellspacing="0" width="100%"></table>
                </div>
            </div>

            <div role="tabpanel" class="<?php echo $siamesa_pane_class("cancelados"); ?>" id="bombeiros-tab-cancelados">
                <?php echo view('grupo_donato_gestao\Siamesa\Views\lista_cancelados'); ?>
            </div>

            <div role="tabpanel" class="<?php echo $siamesa_pane_class("concluidos"); ?>" id="bombeiros-tab-concluidos">
                <?php echo view('grupo_donato_gestao\Siamesa\Views\lista_concluidos'); ?>
            </div>

            <div role="tabpanel" class="<?php echo $siamesa_pane_class("responsaveis"); ?>" id="bombeiros-tab-responsaveis">
                <?php echo view('grupo_donato_gestao\Siamesa\Views\lista_responsaveis'); ?>
            </div>

            <div role="tabpanel" class="<?php echo $siamesa_pane_class("presenca"); ?>" id="bombeiros-tab-presenca">
                <div class="p20">
                    <div class="row">
                        <div class="col-md-3">
                            <div class="form-group">
                                <label for="bombeiros-chamada-data">Data da aula</label>
                                <?php
                                echo form_input([
                                    "id" => "bombeiros-chamada-data",
                                    "name" => "data",
                                    "type" => "date",
                                    "value" => date("Y-m-d"),
                                    "class" => "form-control"
                                ]);
                                ?>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-group">
                                <label for="bombeiros-chamada-turma">Turma</label>
                                <?php
                                echo form_dropdown("turma", [
                                    "" => "-",
                                    "08:30-11:00" => "08:30-11:00",
                                    "13:30-16:00" => "13:30-16:00"
                                ], "", ["id" => "bombeiros-chamada-turma", "class" => "form-control"]);
                                ?>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="form-group">
                                <label>&nbsp;</label>
                                <button type="button" id="bombeiros-carregar-chamada" class="btn btn-default d-block">
                                    <i data-feather="list" class="icon-16"></i> Carregar chamada
                                </button>
                            </div>
                        </div>
                    </div>

                    <div id="bombeiros-chamada-area" class="pt10">
                        <div class="text-off">Selecione a data e a turma para carregar a lista.</div>
                    </div>
                </div>
            </div>

            <div role="tabpanel" class="<?php echo $siamesa_pane_class("pagamentos"); ?>" id="bombeiros-tab-pagamentos">
                <?php echo view('grupo_donato_gestao\Siamesa\Views\lista_pagamentos'); ?>
            </div>

            <div role="tabpanel" class="<?php echo $siamesa_pane_class("financeiro"); ?>" id="bombeiros-tab-financeiro">
                <div id="bombeiros-financeiro-pane">
                    <?php echo view('grupo_donato_gestao\Siamesa\Views\financeiro_resumo', $financeiro_resumo); ?>
                </div>
            </div>

            <div role="tabpanel" class="<?php echo $siamesa_pane_class("custos"); ?>" id="bombeiros-tab-custos">
                <?php echo view('grupo_donato_gestao\Siamesa\Views\lista_custos'); ?>
            </div>

            <div role="tabpanel" class="<?php echo $siamesa_pane_class("materiais"); ?>" id="bombeiros-tab-materiais">
                <?php echo view('grupo_donato_gestao\Siamesa\Views\lista_materiais'); ?>
            </div>

            <div role="tabpanel" class="<?php echo $siamesa_pane_class("leads"); ?>" id="bombeiros-tab-leads">
                <?php echo view('grupo_donato_gestao\Siamesa\Views\lista_leads_palestra'); ?>
            </div>

            <div role="tabpanel" class="<?php echo $siamesa_pane_class("mensagens"); ?>" id="bombeiros-tab-mensagens">
                <div class="p20">
                    <div class="row">
                        <div class="col-md-4">
                            <?php echo view('grupo_donato_gestao\Siamesa\Views\mensagens_status', ["titulo" => "Templates", "disponivel" => $mensagens_contexto["templates"]["disponivel"] ?? false, "rows" => $mensagens_contexto["templates"]["rows"] ?? []]); ?>
                        </div>
                        <div class="col-md-4">
                            <?php echo view('grupo_donato_gestao\Siamesa\Views\mensagens_status', ["titulo" => "Conversas", "disponivel" => $mensagens_contexto["mensagens"]["disponivel"] ?? false, "rows" => $mensagens_contexto["mensagens"]["rows"] ?? []]); ?>
                        </div>
                        <div class="col-md-4">
                            <?php echo view('grupo_donato_gestao\Siamesa\Views\mensagens_status', ["titulo" => "Histórico", "disponivel" => $mensagens_contexto["historico"]["disponivel"] ?? false, "rows" => $mensagens_contexto["historico"]["rows"] ?? []]); ?>
                        </div>
                    </div>
                </div>
            </div>

            <div role="tabpanel" class="<?php echo $siamesa_pane_class("unidades"); ?>" id="bombeiros-tab-unidades">
                <?php echo view('grupo_donato_gestao\Siamesa\Views\unidades'); ?>
            </div>
        </div>
    </div>
</div>

<script type="text/javascript">
    $(document).ready(function () {
        window.markBombeirosTableLoading = function (selector) {
            var $table = $(selector);
            if (!$table.length) {
                return;
            }

            var token = Date.now();
            $table.data("siamesaTableLoading", true);
            $table.data("siamesaTableLoadingToken", token);
            $table.off(".siamesaTableLoading").on("draw.dt.siamesaTableLoading error.dt.siamesaTableLoading", function () {
                $table.off(".siamesaTableLoading");
                $table.data("siamesaTableLoading", false);
                $table.data("siamesaTableLoaded", true);
            });

            setTimeout(function () {
                if ($table.data("siamesaTableLoading") && $table.data("siamesaTableLoadingToken") === token) {
                    $table.off(".siamesaTableLoading");
                    $table.data("siamesaTableLoading", false);
                }
            }, 15000);
        };

        window.reloadBombeirosTable = function (selector) {
            var $table = $(selector);
            if ($table.length && $.fn.DataTable && $.fn.DataTable.isDataTable(selector)) {
                if ($table.data("siamesaTableLoading")) {
                    return;
                }
                if (typeof $appFilterXhrRequest !== "undefined" && $appFilterXhrRequest !== "new") {
                    return;
                }

                if (window.markBombeirosTableLoading) {
                    window.markBombeirosTableLoading(selector);
                }

                $table.appTable({reload: true});
            }
        };

        var siamesaDefaultTabTarget = <?php echo json_encode($siamesa_active_tab_target, JSON_HEX_TAG | JSON_HEX_APOS | JSON_HEX_QUOT | JSON_HEX_AMP); ?>;
        var siamesaTabTargets = <?php echo json_encode(array_values($siamesa_tab_targets), JSON_HEX_TAG | JSON_HEX_APOS | JSON_HEX_QUOT | JSON_HEX_AMP); ?>;

        var recalcSiamesaResponsiveTables = function () {
            if (!$.fn.dataTable) {
                return;
            }

            var visibleTables = $.fn.dataTable.tables({visible: true, api: true});
            visibleTables.columns.adjust();
            if (visibleTables.responsive && visibleTables.responsive.recalc) {
                visibleTables.responsive.recalc();
            }
        };

        var syncSiamesaMobileSectionSelector = function (tabTarget) {
            $("#siamesa-mobile-section-selector").val(tabTarget);
        };

        var handleSiamesaPaneShown = function (tabTarget) {
            if (tabTarget === "#bombeiros-tab-unidades") {
                if (window.initBombeirosUnidadesTable) {
                    window.initBombeirosUnidadesTable();
                }
                window.reloadBombeirosTable("#bombeiros-unidades-table");
            }
            if (tabTarget === "#bombeiros-tab-custos") {
                if (window.initBombeirosCustosTable) {
                    window.initBombeirosCustosTable();
                }
                window.reloadBombeirosTable("#bombeiros-custos-table");
            }
            if (tabTarget === "#bombeiros-tab-pagamentos") {
                if (window.initBombeirosPagamentosTable) {
                    window.initBombeirosPagamentosTable();
                }
                window.reloadBombeirosTable("#bombeiros-pagamentos-table");
            }
            recalcSiamesaResponsiveTables();
            syncSiamesaMobileSectionSelector(tabTarget);
            feather.replace();
        };

        var activateSiamesaPane = function (tabTarget) {
            if (!tabTarget || !$(tabTarget).length) {
                tabTarget = "#bombeiros-tab-dashboard";
            }

            $(siamesaTabTargets.join(",")).removeClass("show active");
            $(tabTarget).addClass("show active");
            handleSiamesaPaneShown(tabTarget);
        };

        $("#siamesa-mobile-section-selector").on("change", function () {
            var tabTarget = $(this).val();
            activateSiamesaPane(tabTarget);
            if (window.history && window.history.replaceState) {
                window.history.replaceState(null, "", tabTarget);
            }
        });

        var restoreSiamesaActiveTab = function () {
            var tabTarget = siamesaDefaultTabTarget || "#bombeiros-tab-dashboard";
            var storedTabTarget = "";
            try {
                storedTabTarget = sessionStorage.getItem("siamesaGerencialActiveTab") || "";
                sessionStorage.removeItem("siamesaGerencialActiveTab");
            } catch (e) {
                storedTabTarget = "";
            }

            var hasTabQuery = new URLSearchParams(window.location.search).has("siamesa_tab");
            if (!hasTabQuery && storedTabTarget) {
                tabTarget = storedTabTarget;
            }

            if (window.location.hash && siamesaTabTargets.indexOf(window.location.hash) !== -1) {
                tabTarget = window.location.hash;
            }

            activateSiamesaPane(tabTarget);
        };

        window.hardReloadSiamesaOperational = function (delay) {
            if (window.siamesaHardReloadPending) {
                return;
            }

            window.siamesaHardReloadPending = true;
            var activePaneId = $(".tab-content > .tab-pane.active").attr("id");
            var activeTab = activePaneId ? "#" + activePaneId : "#bombeiros-tab-dashboard";
            try {
                sessionStorage.setItem("siamesaGerencialActiveTab", activeTab);
            } catch (e) {
            }

            setTimeout(function () {
                window.location.reload();
            }, delay === undefined ? 600 : delay);
        };

        restoreSiamesaActiveTab();

        window.bombeirosUnidadesOptions = <?php echo json_encode($unidades_options, JSON_HEX_TAG | JSON_HEX_APOS | JSON_HEX_QUOT | JSON_HEX_AMP); ?>;
        window.siamesaUnidadesContextoOptions = <?php echo json_encode($unidades_contexto_options, JSON_HEX_TAG | JSON_HEX_APOS | JSON_HEX_QUOT | JSON_HEX_AMP); ?>;

        $("#siamesa-dashboard-mes, #siamesa-dashboard-ano").on("change", function () {
            var mes = $("#siamesa-dashboard-mes").val();
            var ano = $("#siamesa-dashboard-ano").val();
            if (!mes || !ano) {
                return;
            }

            try {
                sessionStorage.setItem("siamesaGerencialActiveTab", "#bombeiros-tab-dashboard");
            } catch (e) {
            }

            var url = new URL(window.location.href);
            url.searchParams.set("siamesa_tab", "dashboard");
            url.searchParams.set("dashboard_mes", mes);
            url.searchParams.set("dashboard_ano", ano);
            window.location.href = url.toString();
        });

        $("#siamesa-unidade-contexto").on("change", function () {
            var slug = $(this).val();
            if (!slug) {
                return;
            }

            appAjaxRequest({
                url: "<?php echo_uri("siamesa_gerencial_plugin/trocar_unidade"); ?>",
                type: "POST",
                dataType: "json",
                data: {unidade_slug: slug},
                success: function (result) {
                    if (!result.success) {
                        appAlert.error(result.message);
                        return;
                    }

                    window.hardReloadSiamesaOperational(0);
                }
            });
        });

        window.refreshBombeirosUnidadeFilter = function (option) {
            if (!option || !option.id) {
                return;
            }

            option.id = String(option.id);
            var options = window.bombeirosUnidadesOptions || [];
            var found = false;

            options = $.grep(options, function (item) {
                if (String(item.id) === option.id) {
                    found = true;
                    return option.status === "Ativo";
                }
                return true;
            });

            if (option.status === "Ativo") {
                if (found) {
                    $.each(options, function (index, item) {
                        if (String(item.id) === option.id) {
                            item.text = option.text;
                        }
                    });
                } else {
                    options.push({id: option.id, text: option.text});
                }
            }

            var blankOptions = $.grep(options, function (item) {
                return !item.id;
            });
            var unidadeOptions = $.grep(options, function (item) {
                return item.id;
            }).sort(function (a, b) {
                return String(a.text).localeCompare(String(b.text));
            });
            options = blankOptions.concat(unidadeOptions);
            window.bombeirosUnidadesOptions = options;

            var tableSettings = window.InstanceCollection ? window.InstanceCollection["bombeiros-alunos-table"] : null;
            if (tableSettings && tableSettings.filterDropdown) {
                $.each(tableSettings.filterDropdown, function (index, dropdown) {
                    if (dropdown.name === "unidade_id") {
                        dropdown.options = options;
                    }
                });
            }

            var $dropdown = $("#bombeiros-alunos-table_wrapper").find("[name='unidade_id']");
            if (!$dropdown.length || !$.fn.appDropdown) {
                return;
            }

            var currentValue = $dropdown.val() || "";
            if (option.status !== "Ativo" && currentValue === option.id) {
                currentValue = "";
                if (tableSettings) {
                    tableSettings.filterParams.unidade_id = "";
                }
            }

            if ($dropdown.data("select2")) {
                $dropdown.select2("destroy");
            }

            $dropdown.val(currentValue);
            $dropdown.appDropdown({
                list_data: options,
                onChangeCallback: function (value) {
                    var settings = window.InstanceCollection ? window.InstanceCollection["bombeiros-alunos-table"] : null;
                    if (settings) {
                        settings.filterParams.unidade_id = value;
                    }
                    window.reloadBombeirosTable("#bombeiros-alunos-table");
                }
            });

            if ($dropdown.data("select2")) {
                $dropdown.select2("val", currentValue);
            }
        };

        window.reloadBombeirosFinanceiro = function () {
            var $pane = $("#bombeiros-financeiro-pane");
            if (!$pane.length) {
                return;
            }

            appLoader.show({container: "#bombeiros-financeiro-pane"});
            appAjaxRequest({
                url: "<?php echo_uri("siamesa_gerencial_plugin/financeiro_resumo"); ?>",
                type: "GET",
                success: function (html) {
                    $pane.html(html);
                    appLoader.hide();
                    feather.replace();
                },
                error: function () {
                    appLoader.hide();
                    appAlert.error(AppLanugage.somethingWentWrong);
                }
            });
        };

        if (!$.fn.DataTable.isDataTable("#bombeiros-alunos-table")) {
            $("#bombeiros-alunos-table").appTable({
                source: "<?php echo_uri("siamesa_gerencial_plugin/alunos_list_data"); ?>",
                order: [[1, "asc"]],
                tableRefreshButton: true,
                columns: [
                    {title: "Matrícula", "class": "w90"},
                    {title: "Aluno", "class": "all"},
                    {title: "Unidade"},
                    {title: "Responsável"},
                    {title: "WhatsApp", "class": "w140"},
                    {title: "Turma", "class": "w120"},
                    {title: "Camisa", "class": "w80"},
                    {title: "Mensalidade", "class": "text-right w120"},
                    {title: "Origem", "class": "text-center w120"},
                    {title: "Status", "class": "text-center w100"},
                    {title: "<i data-feather='menu' class='icon-16'></i>", "class": "all text-center option w100"}
                ],
                printColumns: [0, 1, 2, 3, 4, 5, 6, 7, 8, 9],
                xlsColumns: [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
            });
        }

        window.reloadSiamesaOperationalTables = function () {
            [
                "#bombeiros-alunos-table",
                "#bombeiros-cancelados-table",
                "#bombeiros-concluidos-table",
                "#bombeiros-responsaveis-table",
                "#bombeiros-pagamentos-table",
                "#bombeiros-inadimplencia-table",
                "#bombeiros-custos-table",
                "#bombeiros-materiais-table",
                "#bombeiros-leads-palestra-table"
            ].forEach(function (selector) {
                if (window.reloadBombeirosTable) {
                    reloadBombeirosTable(selector);
                }
            });
            if (window.reloadBombeirosFinanceiro) {
                reloadBombeirosFinanceiro();
            }
            if (window.reloadBombeirosPagamentosResumo) {
                reloadBombeirosPagamentosResumo();
            }
            if (window.hardReloadSiamesaOperational) {
                hardReloadSiamesaOperational();
            }
        };

        $("#bombeiros-carregar-chamada").on("click", function () {
            var data = $("#bombeiros-chamada-data").val();
            var turma = $("#bombeiros-chamada-turma").val();

            if (!data || !turma) {
                appAlert.error("Informe a data e a turma.");
                return;
            }

            appLoader.show({container: "#bombeiros-chamada-area"});
            appAjaxRequest({
                url: "<?php echo_uri("siamesa_gerencial_plugin/lista_chamada"); ?>",
                type: "POST",
                data: {data: data, turma: turma},
                success: function (html) {
                    $("#bombeiros-chamada-area").html(html);
                    appLoader.hide();
                    feather.replace();
                },
                error: function () {
                    appLoader.hide();
                    appAlert.error(AppLanugage.somethingWentWrong);
                }
            });
        });

        $('a[data-bs-toggle="tab"]').on("shown.bs.tab", function (event) {
            if ($(event.target).attr("href") === "#bombeiros-tab-unidades") {
                if (window.initBombeirosUnidadesTable) {
                    window.initBombeirosUnidadesTable();
                }
                window.reloadBombeirosTable("#bombeiros-unidades-table");
            }
            if ($(event.target).attr("href") === "#bombeiros-tab-custos") {
                if (window.initBombeirosCustosTable) {
                    window.initBombeirosCustosTable();
                }
                window.reloadBombeirosTable("#bombeiros-custos-table");
            }
            recalcSiamesaResponsiveTables();
            feather.replace();
        });
    });
</script>
