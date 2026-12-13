Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143358;
	b=Hwxt17KPlXqQ+Sg9BdUG5FiArnVGVufflHAS/l46YzQPdsWx1NEVmHtQ6Bo6MdQBpJvT
	 cUqV1KrCDq7MMgOHMHmCC3Ok6nLundIMurnJ2c99LojIZjulo5qsZaT0sA6ZcyQSQFea0
	 feqjEyk5LO7uqBTv7eCpL/dWobNurAUVPUUrAyYpzGhPo4Bv0b7FUVKln9sGJcF5EgkuH
	 A7XFkyHvyrF7k/S+o2ROqqp1Ef8j1NuqrUBNJZBVX+bxlrpsWpA328Pwt7dSkifK++BAc
	 Gn5drPDvM8l9gXWGuVykjGuozO6WzhY6s0PPIQ4OaEEXXj5F0wpsQ1H2el3xqk7dqFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pei9YJJK7UvTlQ8h+7yY5iG2BThg0xMOU7srLvwec5M=;
	b=RziQkSkH9tZ/OvmsTGtY21iFZ+P5/2/yoe2qCS/xZkCECg966/g/Ku/8thxwEsna/A8H
	 KY6cmigcr4BDO5odL6eGT+QR25OTmu+//k+Gs/MXzbcBvYaGHPZJw3QhymUTcUcrzqipB
	 Hd5hW8R4MMrGAC5C2TU8oM/Nm2W1PmbXGpf35P6YuXjsRjMVzg+W+EPAHRlMZCkmXc9jv
	 LV9yMbepZ3clRH++zwjC7vakfvjZB+1Vq35gSTZDVS6Msigz4X8WUsTRvoRVyPF0VHVnY
	 GWiDe+7noLWkqzjsrLJzaq7+BfwXFnSzUFmGAyNzVUQMOyep0H5ncyf71QBv7YnF1xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L8aGqP4h;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0E8606A327
	for <cgroups@vger.kernel.org>; Sun, 13 Dec 2026 06:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C0E8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L8aGqP4h
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b50fdbb269so517888a91.1
        for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 22:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143357; x=1797748157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pei9YJJK7UvTlQ8h+7yY5iG2BThg0xMOU7srLvwec5M=;
        b=L8aGqP4hFAFLA+jKiRKRrGo5JVZ08P4lWxI0vYlmOAbZWWsHWqaFMMNYuFaKUFMWPS
         q3RwYNt6rSZxQE7UPDz2zeXT1lHfPADwTd0T+3FaHIZJaXzRfN3GV6f50q70Txqf9ggl
         Z3S5SA1sUoS55ePT23eHmgkq2O0O6SWnrZB0kFcSpzPkNso9Nx8v91pSxaJA4LNNojQG
         q1lS2nUk5MZalD2OeTGRMp6ecw13NGRD4rmNrLA2rsg/pJqc28Ze9iwN20eA1dAN8SF+
         B/xD5i9einJ+XukTXtUuP/q5IEAEp4X7JftKHq3JE2pI7VA6IG46GiWjrL23aHrKsFVM
         qEvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143357; x=1797748157;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pei9YJJK7UvTlQ8h+7yY5iG2BThg0xMOU7srLvwec5M=;
        b=v6ivdxYlxJ/Upqmrz5YVF0QbU+z8MqkRFHxmsKgCTZ6Xn2Qwwxip2foH0YOPEhP6q3
         ZYqCBq+EjHH6ayKEOLE5pnneilu8H5/sMeVOfbI1YAV1Q38Q4Y9EHua6nOxgpxJHesmF
         tY0X1fEsXUx59+eC2j27aPyaFQfd6+pydOzA7XKI9avVudNrA+FkXp+wYpZ3lqxG5U3x
         pLywIV0sRnir5LEF0WptiDSSO4vwwEEkM7nHH20zyfeWBmfXYJB6yFYW3bbaqfaqfF0w
         TIMUOpWsfYdkPumYzzSdiEc2FZIvDL9+ZTzDbUzDYSTHfsABU5lDnI5rCBkAT/FbFqiV
         ajfg==
X-Forwarded-Encrypted: i=1; AL+hErGb3GUzxyGW1fQcBrfAjJq5WvJym4OXp2TXhQNK2hTdahAk04RU2rbqN7QKQ6MOjEEGlMdeFSba@vger.kernel.org
X-Gm-Message-State: AB4q+uHkLo6g60r4X9eNW5GP2+RZdZVhHp7tSM5MnAKsi0/OIAbu2eVP
	qmIiouzFw0eZQ+V+N03bmn2N5WKtksiFhAglc8Roa1qzbf8Dw9/Vd1RX
X-Gm-Gg: AZFdTZel0zDampfuiRe4kkuhwMuGvnZZNospXpyJ1CfqM+2PfJ6shk9RUfCN+gfdfDy
	48sf+TzYf1sGd0+9mfGEZe/dfF0eLRcrxrokJHZQI74icUNjShdpbf7IQafEsI+JXSRHUTNZPzE
	CV8HW+HcUPlNHM/Wu6Jou5ePrubSoxRKTk1Tr9tRRGnISX4yZqzTi8Q5bD/tENqfp82zhfz8zzP
	A4vtz7F9jY7Xo5p36a3hX2LkFvfDHLbN0ckFRyhdxk0QbEGHa4JB8SdCxzRwgRUd0zkRxPI9+DR
	Q1DVZoyRemyXj6wLojFXuD9dlff5jxk4I8Lnzy27r9rYlpX4WCareB9niTbeCPtQ2ER09mWtVoB
	HozuMHDfhFV4dfybKl3+aHElHUZ1gS5h07OgD6bSxkVfkVQojjqAt3L/+ARMU/ohG7XCj/KaODc
	DVHrApj50WuOsXVpTuVg+GD8ynQJPK+Td+3/MYwjeUHYAu8hYdeX3Qq88dMa1/wjIF/5CSYWphA
	cWlF+PtVFq+eydJ8hExCz6ePNhXcY6BTUgTTqRX27ZexUFbj+9iZPSgoosLFyYQxmSxQF6R5RMU
	oysh4Un8WrUa2buQfT9KwclEeIPrOIsyyfYEDshVmfk=
X-Received: by 2002:a17:90b:1e41:b0:3b8:5f5b:4cf6 with SMTP id 98e67ed59e1d1-3b8e0638508mr2276486a91.19.1797143357429;
        Sat, 12 Dec 2026 22:29:17 -0800 (PST)
Received: from mac ([117.185.177.57])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf500fccsm10741531a91.12.2026.12.12.22.29.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 22:29:16 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] selftests/cgroup: Rebuild cgroup_util.o when its header changes
Date: Sun, 13 Dec 2026 14:28:59 +0800
Message-ID: <20261213062859.11815-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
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

The shared cgroup_util.o rule tracks clone3_selftests.h but omits
cgroup_util.h, which cgroup_util.c includes directly. Editing that
header leaves the cgroup and sched_ext selftests using an old object
after an incremental build.

Add cgroup_util.h to the rule's regular prerequisites. After a header
edit, verify that the cgroup build recompiles cgroup_util.o and relinks
test_cpu, and that sched_ext recompiles the shared object. Verify that
a subsequent build with no edits does no work and that the KVM
shared-object target continues to rebuild when the header changes.

OpenAI Codex identified the missing dependency, drafted the fix and
changelog, and ran the build comparisons in an arm64 Linux container.

Fixes: 2c754a84ff16 ("cgroup: selftests: Move cgroup_util into its own library")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 tools/testing/selftests/cgroup/lib/libcgroup.mk | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/cgroup/lib/libcgroup.mk b/tools/testing/selftests/cgroup/lib/libcgroup.mk
index bcf6fe251..34a9619a6 100644
--- a/tools/testing/selftests/cgroup/lib/libcgroup.mk
+++ b/tools/testing/selftests/cgroup/lib/libcgroup.mk
@@ -8,7 +8,8 @@ LIBCGROUP_O_DIRS := $(shell dirname $(LIBCGROUP_O) | uniq)
 
 CFLAGS += -I$(CGROUP_DIR)/lib/include
 
-EXTRA_HDRS := $(selfdir)/clone3/clone3_selftests.h
+EXTRA_HDRS := $(selfdir)/clone3/clone3_selftests.h \
+	      $(CGROUP_DIR)/lib/include/cgroup_util.h
 
 $(LIBCGROUP_O_DIRS):
 	mkdir -p $@

base-commit: bdf68bbd018fd8d9ca507a412ab0a20508eace9a
-- 
2.50.1 (Apple Git-155)

