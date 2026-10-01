package energy.lux.projecttemplate;

import energy.lux.loader.Loader;
import energy.lux.loader.User;
import energy.lux.server.ApiServerKt;
import energy.lux.service.SessionRegistry;
import energy.lux.uiservices.ProjectSettings;
import energy.lux.uiservices.inputs.InputCatalogFactory;
import energy.lux.uiservices.scenarios.UserSavedScenarioUtil;
import energy.lux.uplux.UserScenarioRepository;

import java.util.ArrayList;
import java.util.List;

/**
 * Starts the http4k API, serving the built frontend as static files from the classpath
 * ({@code public/}).
 *
 * <p>Args: [http4kPort] (default 8080).
 */
public final class RunProjectTemplate {

    public static void main(String[] args) {
        int publicPort = args.length > 0 ? Integer.parseInt(args[0]) : 8080;

        SessionRegistry sessions = createSessionService();

        System.out.println("[RunProjectTemplate] http4k on http://localhost:" + publicPort);

        ApiServerKt.startApiServer(sessions, publicPort, "public");
    }

    private static SessionRegistry createSessionService() {
        ProjectSettings projectTemplate = ProjectSettingsBuilder.getProjectSettings();

        User projectTemplateUser = UserBuilder.getUser();

        // Null when UPLUX cannot hand one out (no user id, unreachable); that is a normal state and the
        // scenario list simply carries no user-saved scenarios.
        UserScenarioRepository projectTemplateScenarios = UserSavedScenarioUtil.f_getUserScenarioRepository(projectTemplateUser, projectTemplate);

        List<SessionRegistry.DatasetSpec> datasets = new ArrayList<>();
        datasets.add(new SessionRegistry.DatasetSpec(
                projectTemplate,
                () -> Loader.builder()
                        .project(projectTemplate)
                        .user(projectTemplateUser)
                        //.db(new DataReaderProjectTemplate()) an example on how to override loader functionalities
                        .build(),
                InputCatalogFactory.builder()
                        .project(projectTemplate)
                        .userScenarioRepository(projectTemplateScenarios)
                        //.catalog(InputCatalogProjectTemplate::new) an example on how to override uiservice/inputcatalog functionalities
                        .build()
        ));

        SessionRegistry sessions = new SessionRegistry(datasets);
        sessions.warm(projectTemplate.project_name());

        return sessions;
    }
}
