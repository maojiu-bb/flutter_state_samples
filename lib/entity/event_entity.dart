import 'package:flutter/cupertino.dart';

@immutable
class EventEntity {
  final String id;
  final String type;
  final Actor actor;
  final Repo repo;
  final Payload payload;
  final bool public;
  final DateTime createdAt;

  const EventEntity({
    required this.id,
    required this.type,
    required this.actor,
    required this.repo,
    required this.payload,
    required this.public,
    required this.createdAt,
  });

  EventEntity copyWith({
    String? id,
    String? type,
    Actor? actor,
    Repo? repo,
    Payload? payload,
    bool? public,
    DateTime? createdAt,
  }) => EventEntity(
    id: id ?? this.id,
    type: type ?? this.type,
    actor: actor ?? this.actor,
    repo: repo ?? this.repo,
    payload: payload ?? this.payload,
    public: public ?? this.public,
    createdAt: createdAt ?? this.createdAt,
  );

  factory EventEntity.fromJson(Map<String, dynamic> json) => EventEntity(
    id: json['id'],
    type: json['type'],
    actor: Actor.fromJson(json['actor']),
    repo: Repo.fromJson(json['repo']),
    payload: Payload.fromJson(json['payload']),
    public: json['public'],
    createdAt: DateTime.parse(json['created_at']),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type,
    'actor': actor.toJson(),
    'repo': repo.toJson(),
    'payload': payload.toJson(),
    'public': public,
    'created_at': createdAt.toIso8601String(),
  };
}

@immutable
class Actor {
  final int id;
  final String login;
  final String displayLogin;
  final String gravatarId;
  final String url;
  final String avatarUrl;

  const Actor({
    required this.id,
    required this.login,
    required this.displayLogin,
    required this.gravatarId,
    required this.url,
    required this.avatarUrl,
  });

  Actor copyWith({
    int? id,
    String? login,
    String? displayLogin,
    String? gravatarId,
    String? url,
    String? avatarUrl,
  }) => Actor(
    id: id ?? this.id,
    login: login ?? this.login,
    displayLogin: displayLogin ?? this.displayLogin,
    gravatarId: gravatarId ?? this.gravatarId,
    url: url ?? this.url,
    avatarUrl: avatarUrl ?? this.avatarUrl,
  );

  factory Actor.fromJson(Map<String, dynamic> json) => Actor(
    id: json['id'],
    login: json['login'],
    displayLogin: json['display_login'],
    gravatarId: json['gravatar_id'],
    url: json['url'],
    avatarUrl: json['avatar_url'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'login': login,
    'display_login': displayLogin,
    'gravatar_id': gravatarId,
    'url': url,
    'avatar_url': avatarUrl,
  };
}

@immutable
class Payload {
  final int? repositoryId;
  final int? pushId;
  final int? size;
  final int? distinctSize;
  final String? ref;
  final String? head;
  final String? before;
  final List<Commit> commits;

  const Payload({
    this.repositoryId,
    this.pushId,
    this.size,
    this.distinctSize,
    this.ref,
    this.head,
    this.before,
    required this.commits,
  });

  factory Payload.fromJson(Map<String, dynamic> json) => Payload(
    repositoryId: json['repository_id'] as int?,
    pushId: json['push_id'] as int?,
    size: json['size'] as int?,
    distinctSize: json['distinct_size'] as int?,
    ref: json['ref'] as String?,
    head: json['head'] as String?,
    before: json['before'] as String?,
    commits:
        (json['commits'] as List<dynamic>?)
            ?.map((e) => Commit.fromJson(e))
            .toList() ??
        [],
  );

  Map<String, dynamic> toJson() => {
    'repository_id': repositoryId,
    'push_id': pushId,
    'size': size,
    'distinct_size': distinctSize,
    'ref': ref,
    'head': head,
    'before': before,
    'commits': commits.map((e) => e.toJson()).toList(),
  };
}

@immutable
class Commit {
  final String? sha;
  final Author? author;
  final String? message;
  final bool? distinct;
  final String? url;

  const Commit({this.sha, this.author, this.message, this.distinct, this.url});

  factory Commit.fromJson(Map<String, dynamic> json) => Commit(
    sha: json['sha'] as String?,
    author: json['author'] != null ? Author.fromJson(json['author']) : null,
    message: json['message'] as String?,
    distinct: json['distinct'] as bool?,
    url: json['url'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'sha': sha,
    'author': author?.toJson(),
    'message': message,
    'distinct': distinct,
    'url': url,
  };
}

@immutable
class Author {
  final String? email;
  final String? name;

  const Author({this.email, this.name});

  factory Author.fromJson(Map<String, dynamic> json) =>
      Author(email: json['email'] as String?, name: json['name'] as String?);

  Map<String, dynamic> toJson() => {'email': email, 'name': name};
}

@immutable
class Repo {
  final int id;
  final String name;
  final String url;

  const Repo({required this.id, required this.name, required this.url});

  Repo copyWith({int? id, String? name, String? url}) =>
      Repo(id: id ?? this.id, name: name ?? this.name, url: url ?? this.url);

  factory Repo.fromJson(Map<String, dynamic> json) =>
      Repo(id: json['id'], name: json['name'], url: json['url']);

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'url': url};
}
