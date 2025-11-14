<?php

    //Iniciar uma sessão

    session_start();


    $hostname = "127.0.0.1";

    $user = "root";

    $password = "";

    $database = "sala_de_pesquisa";


    $conexao = new mysqli($hostname, $user, $password, $database);


    if($conexao->connect_errno) {

        echo "Failed to connect to MySQL: " . $conexao->connect_error;

        exit();

    } else{

        // Evita caracteres especiais (SQL Inject)

        $email = $conexao->real_escape_string($_POST['email']);
        $senha = $conexao->real_escape_string($_POST['senha']);
        $tipo = $conexao->real_escape_string($_POST['tipo']);


        if($tipo == 0){

            $sql = "SELECT `email`, `senha`, `orientadoresID`, `nome` FROM `orientadores`

                WHERE `email` = '".$email."'

                AND `senha` = '".$senha."'

                ;";

            $resultado = $conexao->query($sql);

            if($resultado->num_rows != 0){

                $row = $resultado-> fetch_array();

                $_SESSION['orientadoresID'] = $row[2];

                $_SESSION['nomeOrientador'] = $row[3];

                $conexao->close();

                header('Location: orientador/orientador.php', true, 301);

                exit();

            } else{

                $conexao->close();

                header('Location: index.php', true, 301);

            }


        } else if($tipo == 1){

            $sql = "SELECT `email`, `senha`, `alunosID`, `nome` FROM `alunos`

                WHERE `email` = '".$email."'

                AND `senha` = '".$senha."'

                ;";
            $resultado = $conexao->query($sql);
            if($resultado->num_rows != 0){

                $row = $resultado-> fetch_array();

                $_SESSION['alunosID'] = $row[2];

                $_SESSION['nomeAluno'] = $row[3];

                $conexao->close();

                header('Location: aluno/aluno.php', true, 301);

                exit();

            } else{

                $conexao->close();

                header('Location: index.php', true, 301);

            }


        } else{

            header('Location: index.php', true, 301);

            exit();

        }


       


    }




?>