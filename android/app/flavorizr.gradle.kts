import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor-type")

    productFlavors {
        create("development") {
            dimension = "flavor-type"
            applicationId = "com.apoorva.aditya.quotability.development"
            resValue(type = "string", name = "app_name", value = "Quotability Dev")
        }
        create("staging") {
            dimension = "flavor-type"
            applicationId = "com.apoorva.aditya.quotability.staging"
            resValue(type = "string", name = "app_name", value = "Quotability Staging")
        }
        create("production") {
            dimension = "flavor-type"
            applicationId = "com.apoorva.aditya.quotability"
            resValue(type = "string", name = "app_name", value = "Quotability")
        }
    }

    buildFeatures.resValues = true
}