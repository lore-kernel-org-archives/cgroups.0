Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798088473;
	b=KBpYLCRq8cvHwUA/VHosaxYhYbj6i3WLJbAYaEEySbKWj574XgvH2Wvlp3RgJLZ02BI2
	 K92fDJD1ZTpunxKmOYHEJ857sbJ1TgHXn5hwIeWs2+Zr7h+qafmOklzXT5AZGnDAYNFt1
	 OmKN63pqj2V70QgpvJzCAEB2vEXQ7vGQ5xvWKmt5DEDbuWTBx5T782U7OaiC1hHW3lMi7
	 9Jlzr8WcjTf9LduXfVlxNbWFdHgXwfG3Kpl0WxrDbnkPnHxCsikWVNYEXOZnbsJGZQC86
	 o7zcXKEwSev1vXO/Eup4eV1QnwnJ9WPiHaJyr3yKRWoPghYXSVC5PzhHLYc8w92y8bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798088473;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CeqxGYi6TOGXIu0R/eplosKRFRLsNgsVq98Z43MkAfE=;
	b=Zpgj45XFxa6L8D/SuK+unN68mvJuuEAL4WxxgB35mG9DEWTOdGQsZCpVKi9722ficZWU
	 CpmVNaOeSA6CqwtSsJmGBIyQONlFwPw4od7fS3Rr/vWVRoO/kmse+gOXqdcdNbySx8I1S
	 RlERvTFc9cursViWU694GiIChDj+d4VI4J0mEL2wM3Cggny+PexAuey4gta4RWHS7m5Cg
	 eXFtrADr+ZogM9/Wqbk9934MXPRpQZTdohfbpKxFbkR9aN1/HyEnwtFJJ90JXXh1I1U7q
	 9j57YBFz15+CLH7bsVlacvoyyv21L55y+9fbS0OF6uZbVM7gY150LTHQ2PmepVfLoFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=Ti30avik;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF32606A31A;
	Thu, 24 Dec 2026 05:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=Ti30avik
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=CeqxGYi6TOGXIu0R/eplosKRFRLsNgsVq98Z43MkAfE=;
  b=Ti30avik8hnjUhfmYQuo/W3gEBYspsv9IBahyu8IBkx3GJgsYJfK/cO2
   Yg8q2uIgC3CZlRyzULI0qShaVCMrfKfy2HEa+/Uqts3Zkg62tpuW0XAX/
   GpHoKwRGAlG8OLQ/k/D0RGrecNujCdDiHVRm4W7qWHBZQEs4i2/1eXSAl
   s=;
X-CSE-ConnectionGUID: tPzG1h73RSGMLIHvbG/Pig==
X-CSE-MsgGUID: Zu8zta3lSNOllwpgLGBBEQ==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,123,1794870000"; 
   d="scan'208";a="311812315"
Received: from nr-lil-536.grid5000.fr (HELO gros-107.nancy.grid5000.fr) ([194.254.60.35])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 06:01:08 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: juri.lelli@redhat.com,
	longman@redhat.com
Cc: linux-kernel@vger.kernel.org,
	Keisuke Nishimura <keisuke.nishimura@inria.fr>,
	Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	cgroups@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH v2] docs: Clarify RT/DL behavior with isolated cpuset partitions
Date: Thu, 24 Dec 2026 05:59:48 +0100
Message-Id: <20261224045948.33720-1-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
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

The cgroup-v2 document says that the CPUs in an isolated partition are
without any load balancing from the scheduler. However, this is only
true for fair tasks; RT and DL tasks are still moved among the CPUs of
the partition.

The deadline document suggests using a restricted root domain to pin a
deadline task, but does not mention the restriction on isolated
partitions. All the isolated CPUs belong to def_root_domain, so the
affinity of a deadline task needs to include all of them when admission
control is enabled. With two isolated partitions, no deadline task can
be created in them.

Update both documents.

Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
v1: https://lore.kernel.org/all/20261207144347.294504-1-keisuke.nishimura@inria.fr/

Changes in v2:
- Mention deadline tasks in cgroup-v2.rst (Juri, Sashiko)
- Clarify when the affinity restriction applies (Juri, Sashiko)
- Keep the RT description, as confirmed by Juri (Waiman)
---
 Documentation/admin-guide/cgroup-v2.rst    | 12 +++++++-----
 Documentation/scheduler/sched-deadline.rst |  8 ++++++++
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admin-guide/cgroup-v2.rst
index 99f19dd26f1d..407fef0f1963 100644
--- a/Documentation/admin-guide/cgroup-v2.rst
+++ b/Documentation/admin-guide/cgroup-v2.rst
@@ -2786,11 +2786,13 @@ Cpuset Interface Files
 	determined by the value of its "cpuset.cpus.exclusive.effective".
 
 	When set to "isolated", the CPUs in that partition will be in
-	an isolated state without any load balancing from the scheduler
-	and excluded from the unbound workqueues.  Tasks placed in such
-	a partition with multiple CPUs should be carefully distributed
-	and bound to each of the individual CPUs for optimal performance.
-	The boot CPU (CPU 0) cannot be used in an isolated partition.
+	an isolated state without load balancing of fair tasks from the
+	scheduler and excluded from the unbound workqueues. Fair tasks placed in
+	such a partition with multiple CPUs should be carefully distributed and
+	bound to each of the individual CPUs for optimal performance.  Realtime
+	and deadline tasks can still migrate among the CPUs of the partition if
+	their affinity allows it. The boot CPU (CPU 0) cannot be used in an
+	isolated partition.
 
 	A partition root ("root" or "isolated") can be in one of the
 	two possible states - valid or invalid.  An invalid partition
diff --git a/Documentation/scheduler/sched-deadline.rst b/Documentation/scheduler/sched-deadline.rst
index 9019b66f6a5b..990bf456792a 100644
--- a/Documentation/scheduler/sched-deadline.rst
+++ b/Documentation/scheduler/sched-deadline.rst
@@ -722,6 +722,14 @@ Deadline Task Scheduling
    echo $$ > deadline_group/cgroup.procs
    chrt --sched-runtime 100000 --sched-period 200000 --deadline 0 yes > /dev/null
 
+ To pin a deadline task to a CPU, use a "root" partition as shown above. Since
+ all the CPUs in "isolated" partitions, CPUs isolated with ``isolcpus=``, and
+ offline CPUs belong to the same default root domain (def_root_domain), the
+ affinity of a deadline task in an "isolated" partition needs to include all of
+ them when admission control is enabled. For example, if two isolated partitions
+ are created, no deadline task can be created in them, because the affinity of a
+ task in a partition cannot include the CPUs of the other partition.
+
 6. Future plans
 ===============
 
-- 
2.34.1

