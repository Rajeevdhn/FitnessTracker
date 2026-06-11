package com.fitnesstracker;

import org.apache.catalina.Context;
import org.apache.catalina.startup.Tomcat;
import org.apache.catalina.webresources.DirResourceSet;
import org.apache.catalina.webresources.StandardRoot;

import java.io.File;

public class Main {
    public static void main(String[] args) throws Exception {
        String port = System.getenv("PORT");
        int portNumber = (port != null && !port.isEmpty()) ? Integer.parseInt(port) : 8080;

        Tomcat tomcat = new Tomcat();
        tomcat.setPort(portNumber);
        tomcat.setBaseDir(".");

        // Resolve webapp directory — JSPs and static files live here
        String webappDir = new File("src/main/webapp").getAbsolutePath();
        Context ctx = tomcat.addWebapp("", webappDir);

        // Mount compiled classes so servlets can be found
        String classesDir = new File("build/classes/java/main").getAbsolutePath();
        StandardRoot resources = new StandardRoot(ctx);
        resources.addPreResources(
            new DirResourceSet(resources, "/WEB-INF/classes", classesDir, "/")
        );
        ctx.setResources(resources);

        // Trigger connector creation (required before start)
        tomcat.getConnector();

        System.out.println("==============================================");
        System.out.println("  Fitness Tracker starting on port " + portNumber);
        System.out.println("  Open: http://localhost:" + portNumber + "/");
        System.out.println("==============================================");

        tomcat.start();
        tomcat.getServer().await();
    }
}
