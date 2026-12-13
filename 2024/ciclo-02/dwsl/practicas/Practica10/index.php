<?php

require_once 'dompdf/dompdf/autoload.inc.php';

use Dompdf\Dompdf;

$dompdf = new Dompdf();

$html = '<html>
    <!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>

    <style>
        table {width: 100%; border-collapse: collapse; }
        th, td {border: 1px solid #000; padding 8px; text-aling: left;}
        th { background-color: #f2f2f2; }
    </style>
</head>
<body>
        <table>
            <thead>
                    <tr>
                        <th>Nombre </th>
                        <th>Cantidad Precio</th>
                        <th>Precio</th>
                    </tr>
            </thead>
            <tbody>
                    <tr>
                        <td>Coca-Cola</td>
                        <td>$2.25</td>
                        <td>40</td>
                    </tr>
                    <tr>
                        <td>Pilsener</td>
                        <td>$1.60</td>
                        <td>40</td>
                    </tr>
                    <tr>
                        <td>Gua guau</td>
                        <td>$0.50</td>
                        <td>10</td>
                    </tr>
            </tbody>
        </table>
</body>
</html>
</html>';

$dompdf->loadHtml($html);

$dompdf-> setPaper('A4', 'portrait');

$dompdf->render();

$dompdf->stream("reporte_de_producto", ["Attachment" => true]   );