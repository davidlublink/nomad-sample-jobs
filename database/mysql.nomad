job "mysql" {
  group "mysql" {
    network {
      port "db" {
        to = 3306
      }
    }

    service {
      name = "mysql"
      port = "db"
    }

    task "mysql" {
      driver = "docker"

      config {
        image = "mysql:8.0-bookworm"
        ports = ["db"]
      }

      env {
        #MYSQL_ROOT_PASSWORD = ""
        MYSQL_RANDOM_ROOT_PASSWORD="yes"
      }
      
      resources {
        memory = 512
      }
    }
  }
}
