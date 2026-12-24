// This is a generated file - do not edit.
//
// Generated from mediatag/comment/v1/comment.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'comment.pb.dart' as $5;
import 'comment.pbjson.dart';

export 'comment.pb.dart';

abstract class CommentServiceBase extends $pb.GeneratedService {
  $async.Future<$5.CreateCommentResponse> createComment(
      $pb.ServerContext ctx, $5.CreateCommentRequest request);
  $async.Future<$5.UpdateCommentResponse> updateComment(
      $pb.ServerContext ctx, $5.UpdateCommentRequest request);
  $async.Future<$5.AddCommentTargetsResponse> addCommentTargets(
      $pb.ServerContext ctx, $5.AddCommentTargetsRequest request);
  $async.Future<$5.RemoveCommentTargetsResponse> removeCommentTargets(
      $pb.ServerContext ctx, $5.RemoveCommentTargetsRequest request);
  $async.Future<$5.AddCommentSourcesResponse> addCommentSources(
      $pb.ServerContext ctx, $5.AddCommentSourcesRequest request);
  $async.Future<$5.RemoveCommentSourcesResponse> removeCommentSources(
      $pb.ServerContext ctx, $5.RemoveCommentSourcesRequest request);
  $async.Future<$5.GetCommentResponse> getComment(
      $pb.ServerContext ctx, $5.GetCommentRequest request);
  $async.Future<$5.ListCommentsResponse> listComments(
      $pb.ServerContext ctx, $5.ListCommentsRequest request);
  $async.Future<$5.DeleteCommentResponse> deleteComment(
      $pb.ServerContext ctx, $5.DeleteCommentRequest request);

  $pb.GeneratedMessage createRequest($core.String methodName) {
    switch (methodName) {
      case 'CreateComment':
        return $5.CreateCommentRequest();
      case 'UpdateComment':
        return $5.UpdateCommentRequest();
      case 'AddCommentTargets':
        return $5.AddCommentTargetsRequest();
      case 'RemoveCommentTargets':
        return $5.RemoveCommentTargetsRequest();
      case 'AddCommentSources':
        return $5.AddCommentSourcesRequest();
      case 'RemoveCommentSources':
        return $5.RemoveCommentSourcesRequest();
      case 'GetComment':
        return $5.GetCommentRequest();
      case 'ListComments':
        return $5.ListCommentsRequest();
      case 'DeleteComment':
        return $5.DeleteCommentRequest();
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $async.Future<$pb.GeneratedMessage> handleCall($pb.ServerContext ctx,
      $core.String methodName, $pb.GeneratedMessage request) {
    switch (methodName) {
      case 'CreateComment':
        return createComment(ctx, request as $5.CreateCommentRequest);
      case 'UpdateComment':
        return updateComment(ctx, request as $5.UpdateCommentRequest);
      case 'AddCommentTargets':
        return addCommentTargets(ctx, request as $5.AddCommentTargetsRequest);
      case 'RemoveCommentTargets':
        return removeCommentTargets(
            ctx, request as $5.RemoveCommentTargetsRequest);
      case 'AddCommentSources':
        return addCommentSources(ctx, request as $5.AddCommentSourcesRequest);
      case 'RemoveCommentSources':
        return removeCommentSources(
            ctx, request as $5.RemoveCommentSourcesRequest);
      case 'GetComment':
        return getComment(ctx, request as $5.GetCommentRequest);
      case 'ListComments':
        return listComments(ctx, request as $5.ListCommentsRequest);
      case 'DeleteComment':
        return deleteComment(ctx, request as $5.DeleteCommentRequest);
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $core.Map<$core.String, $core.dynamic> get $json => CommentServiceBase$json;
  $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
      get $messageJson => CommentServiceBase$messageJson;
}
