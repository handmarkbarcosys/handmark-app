import 'package:get/get.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:handmark_customer_app/helpers/user_preferences.dart';

class GraphQLService extends GetxService {
  late GraphQLClient client;

  Future<GraphQLService> init({String? token}) async {
    final HttpLink httpLink = HttpLink("https://e2a932c3bd.nxcli.io/graphql");

    Link link;

    if (token != null && token.isNotEmpty) {
      final AuthLink authLink = AuthLink(
        getToken: () async => "Bearer $token",
        headerKey: "Authorization",
      );
      link = authLink.concat(httpLink);
    } else {
      link = httpLink; // no header when not logged in
    }

    client = GraphQLClient(
      cache: GraphQLCache(store: InMemoryStore()),
      link: link,
    );
    return this;
  }

  Future<QueryResult> query(String query,
      {Map<String, dynamic>? variables}) async {
    final options = QueryOptions(
      document: gql(query),
      variables: variables ?? {},
      // context: UserPreferences.getToken() != null
      //     ? Context.fromList([
      //         HttpLinkHeaders(headers: {
      //           "Authorization": "Bearer ${UserPreferences.getToken()}"
      //         })
      //       ])
      //     : null,
    );
    return await client.query(options);
  }

  Future<QueryResult> mutate(String query,
      {Map<String, dynamic>? variables}) async {
    final options = MutationOptions(
      document: gql(query),
      variables: variables ?? {},
      // context: UserPreferences.getToken() != null
      //     ? Context.fromList([
      //         HttpLinkHeaders(headers: {
      //           "Authorization": "Bearer ${UserPreferences.getToken()}"
      //         })
      //       ])
      //     : null,
    );
    return await client.mutate(options);
  }
}
