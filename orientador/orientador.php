<html>

    <head>

        <title>.: Meu lindo site :.</title>
        <link rel="stylesheet" href="../style.css">

    </head>
    <body>

        <?php
            // iniciar uma sessão
            session_start();

                echo '<table>
                    <tr>
                        <td width=50%>

                            <center>

                            <span >Bem vindo, '.$_SESSION['nomeOrientador'].'!</span>
                            <br>
                           
                            </center>
                        </td>
                        </tr>
                       
                </table>';
                echo '<a href="cadastrarAluno.php">Cadastrar novo aluno</a><br>';
                echo '<a href="cadastrarSala.php">Cadastrar nova sala de aula</a>';
       
            $hostname = "127.0.0.1";
            $user = "root";
            $password = "";
            $database = "sala_de_pesquisa";
       
            $conexao = new mysqli($hostname,$user,$password,$database);

           
            $conexao -> close();

        ?>
        <br>
        <a href="../sair.php" class='sair'>Sair</a>
    </body>
</html>