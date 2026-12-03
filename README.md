# BioPAX3Exporter

Code to create an [BioPAX Level 3](http://www.biopax.org/ 'BioPAX Level3') file from a pathway drawn from the [Reactome](http://www.reactome.org/ 'Reactome') Graph Database.

## The library

`lib` (`biopax3-exporter-lib`, graph in and BioPAX model out) is published to Maven Central at each release (a `v<version>` tag on `main`); the command line (`cli`) is not, and ships as the Docker image:

```xml
<dependency>
    <groupId>org.reactome.server.tools</groupId>
    <artifactId>biopax3-exporter-lib</artifactId>
    <version>0.0.1</version>
</dependency>
```
