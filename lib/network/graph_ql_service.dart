import 'package:get/get.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQLService extends GetxService {
  late GraphQLClient client;

  Future<GraphQLService> init() async {
    final HttpLink httpLink = HttpLink("https://e2a932c3bd.nxcli.io/graphql");

    client = GraphQLClient(
      cache: GraphQLCache(store: InMemoryStore()),
      link: httpLink,
    );
    return this;
  }

  Future<QueryResult> query(String query,
      {Map<String, dynamic>? variables}) async {
    final options =
        QueryOptions(document: gql(query), variables: variables ?? {});
    return await client.query(options);
  }

  Future<QueryResult> mutate(String query,
      {Map<String, dynamic>? variables}) async {
    final options =
        MutationOptions(document: gql(query), variables: variables ?? {});
    return await client.mutate(options);
  }
}
