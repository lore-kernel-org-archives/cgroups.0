Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392293;
	b=oSWlGsm+d8lEmZ6MUnlyjEgmDJcMVgVXOyVEoxCwVR7hc8wh7ajqJYojO6J6KLW3ZRRo
	 oZMx7dkqogyGOQTRKC98t1Q0M0Oomj86nKmx+rvdn1I9MzhIkPurvps2hTyxi56K87xDE
	 2TRcDUAUpRWnYqxP7ufZ5Y33zkIWD6l38oZ4SWvQEE0K3u10RQSIWs019aEfw3cXPypWu
	 McwzcfEZuGCIVBNstPGKpU4uWZiTBRUHS5hZGx0fV6lx0jqBLDR4j/0iPDgKOj7vn6hZP
	 bBI5jFV546ZU5TwZc05mJyzvPiyW7wfYUaesCqzAwXpAUzWPs8uypCtcl9OoXGSfTEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+HwBI06iywIFJV5o5/dcRp1CIGvRGXMcr1T3Z6tUtTs=;
	b=QXj0MHKPuRJ+gDbzRrzOVpPNyJQD5pavQcYhCgehkzL6lMSTiKtLMBbCJ/wMiD95hNLy
	 6MCrV383L7cHMfzchmVi95lQOyRlMMukqU/7OC6WWIGVyOZonUDQBAhdzA6rihsvVRYxp
	 C2VUL/h73W5KOcI1dGit1b6yG08IWhOeIg7S8HU5F9o4SH464R+fI/QkqTEh6uV7BsjnX
	 DuGWRsoiAcgL8kty8/f4IaOsDA7dbVz2H38f50TMiekYRVqV2XE50kIBESpGM31MrXhss
	 CeK/mVeYVjej0qtq8E1vR7nuXxs1XmK7+v9Q9CCPvHIIdGCkR9BK3PybFc7aUn6SzMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Whkvil6h;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E07F8606A32C
	for <cgroups@vger.kernel.org>; Fri,  4 Dec 2026 13:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E07F8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Whkvil6h
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so1929732eec.1
        for <cgroups@vger.kernel.org>; Fri, 04 Dec 2026 05:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392292; x=1796997092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+HwBI06iywIFJV5o5/dcRp1CIGvRGXMcr1T3Z6tUtTs=;
        b=Whkvil6h3a0RZ2ps5TiUklexhKRTfJmtrtU6BGbz4DujVg3LdgLSB3l/tRCTr0Vu1H
         soZ9v+DzgN4LQv9ZLrwCge/0pAUfP2BYiKidaoP0mdgEt2WyPrlMXRx6irofe3wKP+FG
         +ZEuHWnY0Rl2HJpM4Cu8/oofzag77E0ZiISKFlWFj0/Px93ae3r3c1EQQ1fjZbbFgP1N
         5gd4x1jTcDhUg0+zARinafCmDyyjGMNgHbzZwEKCfZitZFVh6Qhg6eZEL7DiRIDkm24i
         7IJAqv4aCbK536NTe/P8pP9gho7/x9OWZsE+5OvaKo5j0xlsVw/8wPQe/NxAWBB7flTQ
         E+pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392292; x=1796997092;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+HwBI06iywIFJV5o5/dcRp1CIGvRGXMcr1T3Z6tUtTs=;
        b=Yj6JlDNsxR8iN25h09hnamabPmnM0iMkxAT+Xn8le/qSSO4ZgDayieZlbyUgNGfvVe
         rlYFftRW7zXKkmPhVXK0bG80Xg6oQpJgTETmVaAKecT3ivASwRCMUSPPa5215+pLDl52
         oQIcTyrf23G8CkJT5fask1OkJKHqr5wpjD2haSva0NX+ZQPWmGgwZk0kjc1IvUZGBzFo
         G+RfuqNMS1uohqeca7mBAz0rK6RA0ClLimrGByLzQiIdtmqCgQzMUx+zR9AfLtlQS1LN
         fnSxV+HTTbHvHzl2vqYvPMD78DhFeU0gf729g0n3dn8EZT2nWwSScitiEdnowfbhJhMu
         PePw==
X-Forwarded-Encrypted: i=1; AL+hErHMrg2uYwMRwND168FF8/yvA0DdC9QKV+aU4aVfo7mN9mhemIav6dD3I3wUultkbAZFg7OLevWq@vger.kernel.org
X-Gm-Message-State: AB4q+uHnUHjDTanK9x0KUjqKOmFR55SLVqbOrj094BOMf/E8nv/c0ZI0
	b6DmAGaRCrEXOMiJ7/8xva7J+JB5ICz1fkGxd4cKJxrEty9WbJXl7TYC
X-Gm-Gg: AZFdTZeGNxy54uPG4wzwIYt9BuOFW1Wj4sCbEBlFnQoQavFeq1udch2SprtI0BXhR6+
	w+OAcXSao9hRU92Qahauruapm9F1VXBCx9KjjEUOx1+fVl8ua/OYQylybJ9X/uQejpfG43fbP4/
	3Qn1yCf3dZrm+6gQz74rP0KPYKSs47CE3ObrM0M69M0P0hJC66K/8VltDRZJBUN/12dkhTF0tGS
	xJvr8Wme6dZ72bNjDET5W+dUWD6+5PukbmUbIxKNljj1EsSMM27MGv2YDLA1wzk0qW6/vnNaFvw
	MiQ7k25vmiuflnytKfr2wsLjZtlOCnqTn3yJkSv1gFwC/k1xAT58RNP0azeWjMvjhCe4mKmnwBU
	HgPcMBdHfPh0qeSzXjZK7+91PhHKARdBj5vNsW+XJLgZJ0H7+fTcmPGUztTFFGcMK0EEYFmM4ZS
	Va/IYJ6ne4KaWW8AupskiDQ63UOzAzhksBd/MpEhg/+WI6rL2dhLWTp7jCo+74SBHB6s8FGWf/0
	NmsbweoHLosw8Q504+xZEuIjaHDuis/N2U0HUnLwpUmZQYIc7wVha3WuPSPt+S9BR94v0B/R4i/
	TIXzj0vxVS+EG6Xe9dFh/VPvJPP12ksiaFzSQaEW5/Bf4DWJihFQm961ogXYzBsrSdjwoHAeXc0
	KPK85TKthQvU=
X-Received: by 2002:a05:7301:d805:b0:386:e9bb:d9d3 with SMTP id 5a478bee46e88-3875216c2a3mr2037108eec.28.1796392291852;
        Fri, 04 Dec 2026 05:51:31 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm8972759eec.25.2026.12.04.05.51.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:51:31 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Waiman Long <longman@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Matthew Ruffell <matthew.ruffell@canonical.com>,
	Caron Wills <caron.wills@pulsar.com>,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH cgroup/for-7.4-fixes 0/2] cgroup/cpuset: Don't migrate the parent's memory on CLONE_INTO_CGROUP
Date: Fri,  4 Dec 2026 13:51:24 +0000
Message-ID: <20261204135126.598380-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Since v7.3, a child created with CLONE_INTO_CGROUP in a cpuset with
other mems has its mm migrated at fork. This moves the parent's memory:
the pages the two share, and with CLONE_VM, as posix_spawn() uses, also
the policies of the parent's mappings. Patch 1 stops the migration at
fork and leaves a shared mm alone. Patch 2 adds tests.

Caron Wills's "cgroup/cpuset: Don't make a forking task wait for memory
migration" [1], posted by Matthew Ruffell, removes the wait for this
migration, and Tejun asked for it to be split. With patch 1 there is
nothing to wait for at fork, so only its change for cpuset_attach() is
still needed. That part applies on top of patch 1; the cpuset_fork()
part conflicts.

Tested on cgroup/for-7.4-fixes in a KVM guest with two NUMA nodes: the
new tests fail without patch 1, also with only [1] applied, and pass
with patch 1. test_core, test_cpuset_prs.sh and the other test_cpuset
tests pass.

I used Claude Code to find the issue, write the patches and run the
tests. I reviewed the patches.

[1] https://lore.kernel.org/all/20261103075940.110308-7-matthew.ruffell@canonical.com/

Hang Zhengyang (2):
  cgroup/cpuset: Don't migrate the parent's memory on CLONE_INTO_CGROUP
  selftests/cgroup: Test CLONE_INTO_CGROUP into a cpuset with other mems

 kernel/cgroup/cpuset.c                       |  23 ++-
 tools/testing/selftests/cgroup/test_cpuset.c | 201 +++++++++++++++++++
 2 files changed, 220 insertions(+), 4 deletions(-)


base-commit: f7d2a428108d90a4e3fdd2c4d7e4660e780855ff
-- 
2.53.0

