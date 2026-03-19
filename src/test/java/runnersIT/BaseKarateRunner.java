package runnersIT;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;


public abstract class BaseKarateRunner {

    protected Results runSuite(String suiteTag, String suiteName) {
        String env = System.getProperty("karate.env", "dev").trim();
        String service = System.getProperty("service", "").trim();
        String extraExpr = System.getProperty("karate.tags", "").trim();
        int threads = Integer.parseInt(System.getProperty("threads", "5"));

        // Enforce service always (align with karate-config fail fast)
        if (service.isEmpty()) {
            throw new IllegalArgumentException(
                    "Missing -Dservice. Example: -Dservice=dummyjson"
            );
        }


        List<String> tags = new ArrayList<>();
        tags.add(suiteTag);            // e.g. @regression
        tags.add("@svc_" + service);   // e.g. @svc_apinegocio


        // strip one pair of surrounding double-quotes (Windows cmd.exe quirk)
        if (extraExpr.length() >= 2 && extraExpr.startsWith("\"") && extraExpr.endsWith("\"")) {
            extraExpr = extraExpr.substring(1, extraExpr.length() - 1).trim();
        }


        if (!extraExpr.isEmpty()) {
            // AND via whitespace: "@vidaley @testcase2" -> ["@vidaley","@testcase2"]
            // OR via comma within a token: "@testcase1,@testcase2" -> ["@testcase1,@testcase2"]
            //[@regression, @svc_apinegocio, @vidaley, @testcase1,@testcase2]
            //... -Dkarate.tags="@vidaley @testcase1,@testcase2" -Dthreads=5 -Dretries=2
            Arrays.stream(extraExpr.split("\\s+"))
                    .filter(s -> !s.isBlank())
                    .forEach(tags::add);
            System.out.println("final tags: "+tags);
        }

        String reportDir = "target/karate-reports/" + suiteName + "/" + env + "/" + service;

        return Runner.builder()
                .path("classpath:features/tests")
                .tags(tags.toArray(new String[0])) // separate strings => AND; comma within string => OR
                .reportDir(reportDir)
                .outputCucumberJson(true)
                .outputJunitXml(true)
                .parallel(threads);
    }
}
