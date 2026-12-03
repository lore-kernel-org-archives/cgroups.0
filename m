Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327935;
	b=Rrk8Q1XfTH9ynk32YqAEWarjkGnuvfQWu+Q2ucfQzVNj/AOj6SRM78HUu701FpY/8PdW
	 0L9d6vwJ3ZfmIm1hoOysC4t3NuC54hMwSYiwBn40lyEXxZbAmMHJElGpyPnVmgzZC8VuC
	 21vRfFgbLFMoygLqLGzkaPlp1BNphcGYGZ7+gJdxE7UrKlgWmCfVSqTA1GOPsa6+5DAbd
	 H2MzK3S7jkW9Zu/AAIbpOUsXinW1GTD5val1RznNXj30F7tnWR7Dsxh6SOytmATnpLCBa
	 vKM/64nWeJzDLGEjnflGZadU+YsD4K9QJ4zu4n0tXOUdg8LsGyxTwczpRPwptK+C4fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gnmwHE2ZWBwIb85EQs0PZU5YJw4CgGJMIxN6hRbWkqk=;
	b=SxBE3DqRp8bMOtbbL9mxugvHbNlkZ8nbFh6VMz9Cy4Rn36cx52Npb4zjpHCkltYSslz1
	 R80QWcWGSfifTtjHxEC3KwZBqIP2GDPtGqkXmRHJYLSlZz5gYwLv4QhgzAzjPLM6sbLHt
	 PIfMxSnLDrtvJOuj4S8SwHMOsxHX5LwLUZH0XIOS4eNtqPhvouf5QVdxFVhxZc8nF0dDo
	 +Molc2x8Tx5musfEX2+lXAr1rpLE7vna4bGXMggJh6mlWiR5NiiyYne1cw1oZbcknWB/B
	 5lFZ7SXzwE42vnNnBGZ9D3prGkRPutmxFbgCUCHmbL0uNH48pjfyj+ZZqz3dvbRCkSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XoGthnHJ;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3854A606A698
	for <cgroups@vger.kernel.org>; Thu,  3 Dec 2026 19:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3854A606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XoGthnHJ
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b589050416so193384c88.0
        for <cgroups@vger.kernel.org>; Thu, 03 Dec 2026 11:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796327934; x=1796932734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnmwHE2ZWBwIb85EQs0PZU5YJw4CgGJMIxN6hRbWkqk=;
        b=XoGthnHJ2T3pThZuqR5EUpxKPXKDLVQ3+voWZF51JdC8xFJWUMzfR+61t3L+ETu+M4
         ek9QZJToRH1ZYYiQ6S7hmS8LYT94Ja561w+qjbt6mvEvCwCNfWLuCNzIPMw/hySfs/hf
         FShvgb69J0OtB/fzPwqUxyOw57wFv7TKycv1iNeQShI/N/lxtRuauejoRo2izfyb0W0X
         9bxHUTdpBw2eCNSdWFd0R6bQgcVDh5hcFN8QlqUPzvBsS47QLHECb9M7Bfymiey0zXD7
         FPPu3EJJUK+ptEwJ2HfgjstLfGMYv93gjxwJE0YZoqP8YVRiAt+sJ5poLDGNJRD9IxQt
         I93w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327934; x=1796932734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gnmwHE2ZWBwIb85EQs0PZU5YJw4CgGJMIxN6hRbWkqk=;
        b=eIQ4LT3HmKKuCqWD4J6Lur936U0z5wZ04dwgrZQTz3+lxzy+po21Fc9lyJrBoWF/JX
         bVpPmJhQmZfOfcnB2gA2ZdiOI5OzzsAwczQTIVqwsTQN4yZr4MJLXG1uiTwVlUh3kbZo
         z/qieSX1tDhuCMezLSMBfDVI78jwuQ7bCgd8NxAyLkarwiFSiuQgLTrJc6mt3WzRuHF1
         Aw0yG/J1ikTYgUwl06AhnYquKzHMJTIZVdizHF1SQ8lB+Vxkl8XgJaZNGyUDMKoboGcX
         iTIBJOo5Ycs/5FvALjx705GlzJjE93bqUnPj4vHm8687aWSlVglQkWqt6g8cnbrU2eHt
         6sCw==
X-Forwarded-Encrypted: i=1; AL+hErFAIWHH7TfluAoUtdShliUP+iJXC/b+khHFGIYjH5LQwdcdftrTIVXIDYaAI6SsyefOt9ebCXA6@vger.kernel.org
X-Gm-Message-State: APuU4Z+oLVBprDTv5yW7mJmD+EnwveQ1CF1j6ZLw5W/dvRGH+gCY+hGD
	9iwms8XrWGY3hc2k9xCWa0Ode5vRtl+YwOe+NR1byTLr9mHRKQ7PtymjLpePRblrizs=
X-Gm-Gg: AZFdTZfphYTvX2rtH5KSLystQvUHculkboOmJwmmjAAAfRMqRdXGtfLxz+698fSlC1Z
	tN1oD8A6eaKpbxZ+fzGsNDE+WqRcVKqhxtyix3AUrJVHyOdJ+hdiRVhdxoFu1A1/E/9eBzha/B5
	gYF+ooAKE+fHvXT062Y7mUJztrO4mVMqe220421Gd/btwbzSqU/kvYAFiJowc37gQWpfQxnn3PT
	Db5poaDSO6s2bSnHwkiorkCp4bItC0TzhWAN19oYN3IWN12oK69o3vN7SoWRK0s2Kdqid00U4lR
	aa6azNLSZADRsn5tE04fPofC1gj2es1KX96epcC9TatpzpS5wVwsGt2AfodXL26qKYk3e7gLHbX
	+rgQxkMSlhq0Ov922JbYVqedX4S8Hg0ErvlKHRTjoFPb17BeCbw260Nd0twc//ATNESbURm/JM7
	sJKIsvAiWzWs03xVATAlzyRlsYyVxyDBRKB9GYJWbKQQx+t9pGrIFBbhgpRTyypwhg87Mv5X08O
	Hj7pJ0zR86kzrQxYIB8ksA+Q81gF4kjxFDw0/PBEVV6OagYXd77elDzQd+PyeUFSizx4CrLAz24
	NIhYoYqIuXkV5BVrYwuvNNPTxWXqsVyzmLLnUOtEtI19xZdgahQd2nZq/B4f0st++g==
X-Received: by 2002:a05:701b:2815:b0:1b5:22d1:1eb5 with SMTP id a92af1059eb24-1b55693615emr44330967c88.37.1796327934157;
        Thu, 03 Dec 2026 11:58:54 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm327613c88.9.2026.12.03.11.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:53 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Waiman Long <longman@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] selftests/cgroup: Test partition switches after a sibling releases CPUs
Date: Thu,  3 Dec 2026 19:58:43 +0000
Message-ID: <20261203195843.187930-3-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203195843.187930-1-hang.zhengyang1010@gmail.com>
References: <20261203195843.187930-1-hang.zhengyang1010@gmail.com>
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

Add two cases each to TEST_MATRIX and REMOTE_TEST_MATRIX. A sibling
releases its exclusive CPUs 3-4, then a partition with cpuset.cpus 2-5
is switched from root to isolated or back. It should take CPUs 3-4 from
its parent, which leaves CPU 1 to the member cpusets next to it.

Without the previous patch, the parent keeps CPUs 3-4 and the new cases
fail.

Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 tools/testing/selftests/cgroup/test_cpuset_prs.sh | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_cpuset_prs.sh b/tools/testing/selftests/cgroup/test_cpuset_prs.sh
index 1397ec428c46..fb3d1440d1e8 100755
--- a/tools/testing/selftests/cgroup/test_cpuset_prs.sh
+++ b/tools/testing/selftests/cgroup/test_cpuset_prs.sh
@@ -440,6 +440,11 @@ TEST_MATRIX=(
 	" CX2-3:P1    .     .     C3  T:O2=0:O3=0:X  .     .      X3   0 XA1:|XB1:3 A1:P-1"
 	" CX2-3:P1   X3     .     C3  T:O2=0:O3=0:X  .     .      X3   0 XA1:|XA2:|XB1:3 A1:P-1"
 
+	# Switching a partition between root and isolated after a sibling
+	# released its exclusive CPUs takes those CPUs from the parent.
+	" C1-4:X3-4   .     .   C2-5:P1    X      .      .      P2   0 A1:1|B1:2-5 B1:P2 2-5"
+	" C1-4:X3-4   .     .   C2-5:P2    X      .      .      P1   0 A1:1|B1:2-5 B1:P1 ."
+
 	# A child cannot recover until its exclusive CPUs are available again.
 	" CX1-4:P1 CX3-4:P1 .     .     X1-2     .      .      .     0 A1:1-2|A2:1-2|XA2: A1:P1|A2:P-1"
 	" CX1-4:P1 CX3-4:P1 .     .  X1-2:X1-4   .      .      .     0 A1:1-2|A2:3-4|XA2:3-4 A1:P1|A2:P1"
@@ -712,6 +717,15 @@ REMOTE_TEST_MATRIX=(
 	"  CX2-3:T  .   C2-3:X2:P1  .       .       .  \
 	      .      .     X2-3    .       .       .     p1:1,4-7|c11:2-3 \
 							 p1:P0|c11:P1"
+	# Switching a remote partition between root and isolated after a
+	# sibling released its exclusive CPUs takes those CPUs from the top
+	# cpuset.
+	"  CX1-5     .    X3-4   C2-5:P1   .       .  \
+	      .      .     X       P2      .       .     p1:1|c11:1|c12:2-5 \
+							 p1:P0|c11:P0|c12:P2 2-5"
+	"  CX1-5     .    X3-4   C2-5:P2   .       .  \
+	      .      .     X       P1      .       .     p1:1|c11:1|c12:2-5 \
+							 p1:P0|c11:P0|c12:P1 ."
 )
 
 #
-- 
2.53.0

