Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366272;
	b=t8dYpaL/xZGzjjGsqAoh1+qCZjkltqNqp9R/vLfgHSzn86Oe4ZwSZQFQqlCCcA2y5UCp
	 erPnFiLO/UazSTcRn7Z3jhzXRVcaMIPtAHGOt7GIbKtuJcQAh6PPRBWelX1fhciIVYHoa
	 GYaTP8HWoQ19yu83MY10lTxL1BiWttzXN2kXHQOgCtYLH18HChxH0M9RzPV8TBtSToeEH
	 RnfpWxOtqKqngmV6s3QCi9wKR5vG1UVpWOxMmpXmFqBanuXxAyyv7Bm3Uuhn2ne5FLMhl
	 itJviwIK6zbtZaSYugchZdT5BqSdp7pq5f7Vm1gwe02TYRPJS3PpVRSV5qR2sqgOAjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366272;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ie6Dy1Dqc4hZ32XVbQrFyfNyUmSIR2tvrGP1a+R/f6o=;
	b=rh5fKNYTRFdN2rR9cbp71VA+hQmokOBlIWnT5nCAXCdGCBvvLDzdtwgMZqFPSbqLGZNA
	 Y9dWiHSZbfFGTsnYp0hVh/fY226ICgk55Q6c6maM5pYAmZmxFxPl2QHfNDu0MJG1ynxzz
	 00Tulv5NwimJvUtwtUntj7fyRPI9KAjI6yyZceZxkkxRkzkwsUSt7p4Bo/yD0P7V53GkU
	 /8yYgr/kF6uWsrlBRdA1bYgOdS+HI9ezcdLVVO9dxjDfgyZmuSCZbqpdMDjQuS50jp4ac
	 GxJffQmo651XVQ5U5Pl5FUJruixNlEX6ywxUu/7Y3g3kjvoCNWMsqpIFjjjg7a1mlBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=FUXebgAs;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=bzVYWJwD;
	arc=none smtp.remote-ip=125.209.209.16
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2305606A337
	for <cgroups@vger.kernel.org>; Fri,  4 Dec 2026 06:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2305606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=FUXebgAs;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=bzVYWJwD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796366270;
	bh=6J2FwqNYCN0E4CMvrFfO8lELVC6wUyzlbnpLHgzBaIE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=FUXebgAsOD8lAlSngMh4hg26mD6stZa/zLAAbJSYDNNoW0c07KHJUSsrfU6x08KIP
	 zAigmLsty9zpSAPhNKZEyWFxWP2JPucYlYwd0V/sT8yZD/O9uvxXKpbLdktpwtDY9f
	 ROFuG5gGtBw2Vl4fCGXzoB8a5vxPQhUQBb8gLcfETVPJGiwkl2hBMx4udGWlJq1lfe
	 NlmcifK57shEMn9LrEqVESuECiSTwpOG3RjYrALlrLDHtgnC5zBk8jT1vqDVwGGdHA
	 63mPDfcd3o8RBqAo7C6caxCdAmzpODnt9ayxkiRM+QY/5RDAXJCEADY/K/PtXvH+Lh
	 oROIsFhmGznHQ==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id dV637Fw4Qo2ZvBoo4MJ3Pw
  for <cgroups@vger.kernel.org>;
  Fri, 04 Dec 2026 06:37:50 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796366270; bh=6J2FwqNYCN0E4CMvrFfO8lELVC6wUyzlbnpLHgzBaIE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=bzVYWJwDq2qgy4gLyMCAI9FWf7yPOanvjzAbF9kYVGPTYO4EX5umdQK0GxVTD2AyG
	 8layUPEsb5+4qt73hhAVRXn+fv+Deoo1fukG+683Rjl9oAL2BEtvY8uF+Ds+UU1hf6
	 sViZZjxIKg+t6AikBl53uL8slY+Wa9ckuUTYZPI3yFFa+Da6iroaCMgXFg2Thea2I3
	 p+Ieu0ZdkcluLvwAHD3loj2Ymm9EU0FoOcoH8LVGF0gfDTpZlxLI3xNSOAsAjFn0pz
	 94eaxlgrutywv4sqgCwx2y2DviTJVyrqrCbi+CGuYVfOjOeefPLbPx0CHdPRoUmn7o
	 OSwZer98Jls9g==
X-Session-ID: piwigNZTQ-K+esYQLL0iKA
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: e9nqKqMlFqJZ+HmlFo2q+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id piwigNZTQ-K+esYQLL0iKA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 06:37:49 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Waiman Long <longman@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] cgroup/cpuset: reject partition CPUs unavailable from parent
Date: Fri,  4 Dec 2026 15:37:49 +0900
Message-ID: <179636379461.1106205.6195514289695211397@skku.edu>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

An invalid local partition can have a remote descendant whose CPUs come
from the top cpuset. When the local partition becomes valid again, its
effective exclusive mask can include a CPU that the remote partition
already removed from the parent's effective_cpus. The two partitions then
own the same CPU.

During partition validation, require each active CPU newly taken by the
partition to be available in the parent's effective_cpus. Keep allowing a
valid partition's existing effective exclusive CPUs, since those have
already been removed from the parent.

Fixes: 181c8e091aae ("cgroup/cpuset: Introduce remote partition")
Suggested-by: Ridong Chen <ridong.chen@linux.dev>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Move the overlap rejection from update_parent_effective_cpumask() into
  validate_partition(), as suggested by Ridong Chen.
- Require newly acquired active CPUs to be present in the parent's
  effective_cpus while allowing a valid partition's existing ownership.

v1: https://lore.kernel.org/all/179611520879.292090.13931935686523381061@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The complete tools/testing/selftests/cgroup/test_cpuset_prs.sh test passes
before and after this change.

A reproducer is available on request.

 kernel/cgroup/cpuset.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/kernel/cgroup/cpuset.c b/kernel/cgroup/cpuset.c
index 3e0ed61f3a88..89505551e94e 100644
--- a/kernel/cgroup/cpuset.c
+++ b/kernel/cgroup/cpuset.c
@@ -1449,7 +1449,7 @@ static enum prs_errcode validate_partition(struct cpuset *cs,
 					   struct cpumask *new_excpus,
 					   struct cpumask *del)
 {
-	int parent_prs;
+	int cpu, parent_prs;
 
 	if (new_prs == PRS_MEMBER)
 		return PERR_NONE;
@@ -1459,6 +1459,14 @@ static enum prs_errcode validate_partition(struct cpuset *cs,
 
 	if (!parent)
 		parent = &top_cpuset;
+	for_each_cpu_and(cpu, new_excpus, cpu_active_mask) {
+		if (cpumask_test_cpu(cpu, parent->effective_cpus))
+			continue;
+		if (is_partition_valid(cs) &&
+		    cpumask_test_cpu(cpu, cs->effective_xcpus))
+			continue;
+		return PERR_NOCPUS;
+	}
 	parent_prs = parent->partition_root_state;
 	if (parent_prs > 0) {
 		enum prs_errcode err = prstate_housekeeping_conflict(new_prs, parent_prs,
-- 
2.43.0

