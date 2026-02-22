<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="utf-8"/>
    <title>BIBLIOTECA</title>
    <link rel="stylesheet" type="text/css" href="_css/estilo.css"/>
</head>
<body>
    <header id="cabecalho">
        <hgroup>
            <h1>BIBLIOTECA</h1>
            <h2>Gerênciador de Bibliotecas</h2>
        </hgroup>
        <nav id="menu">
            <h1>Menu Principal</h1>
            <ul>
                <li><a href="index.php">Início</a></li>
                <li><a href="livros.php">Livros</a></li>
                <li><a href="dvds.html">DVD's</a></li>
                <li><a href="fale-conosco.html">Fale Conosco</a></li>
            </ul>
            <div id="divBusca">
                <input type="text" id="txtBusca" placeholder="Buscar..." />
                <img src="_imagens/lupa.png" alt="Buscar..." id="btnBusca" width="40" height="40"/>
            </div>
        </nav>
    </header>

    <section id="corpo">
        <h1>Editar Livro</h1>
        <form class="formulario" method="POST">
            ISBN: <input type="text" name="isbn"><input type="submit" value="Buscar" name="btnbuscar"><br>
            Nome: <input type="text" size="50" maxlength="100" name="nome"><br>
            Autor: <input type="text" size="50" maxlength="30" name="autor"><br>
            Descrição: <textarea rows="10" cols="40" name="desc"></textarea><br>
            <input type="submit" value="Atualizar" name="btnatualizar">
        </form>

        <?php
        include('conexao.php');
        // Preenche o formulário com os dados atuais
        if (isset($_POST['btnbuscar'])) {
            $isbn = $_POST['isbn'];
            $sql = "SELECT * FROM tb_livro WHERE cd_isbn = '$isbn'";
            $resultado = mysqli_query($conexao, $sql);
            while($reg = mysqli_fetch_array($resultado))
			{
            echo "
                <script>
					document.getElementsByName('isbn')[0].value = '".($reg['cd_isbn'])."';
                    document.getElementsByName('nome')[0].value = '".($reg['nm_livro'])."';
                    document.getElementsByName('autor')[0].value = '".($reg['nm_autor'])."';
                    document.getElementsByName('desc')[0].value = '".($reg['ds_livro'])."';
                </script>
            ";
			}
        }

        // Atualiza os dados
        if (isset($_POST['btnatualizar'])) {
            $isbn = $_POST['isbn'];
            $nome = $_POST['nome'];
            $autor = $_POST['autor'];
            $desc = $_POST['desc'];
            $sql = "UPDATE tb_livro SET 
                    nm_livro = '$nome',
                    nm_autor = '$autor',
                    ds_livro = '$desc'
                    WHERE cd_isbn = '$isbn'";
            $result = mysqli_query($conexao, $sql);
            if ($result) {
                echo "<p>Livro atualizado com sucesso!</p>";
            } else {
                echo "<p>Erro ao atualizar: " . mysqli_error($conexao) . "</p>";
            }
        }
        ?>
    </section>

    <footer id="rodape">
        <p>
            Copyright &copy; 2025 - by ...<br />
            <a href="https://www.facebook.com/..." target="_blank"><img src="_imagens/facebook.png" width=100 height=100></a>
            <a href="https://twitter.com/..." target="_blank"><img src="_imagens/twitter.png" width=100 height=100></a>
        </p>
    </footer>
</body>
</html>
