Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091739;
	b=QwL7dD+XGXP+KYIKMa0Wle81r2TRiqLbGkKGSk7Vwdjsug5OMtVB4yuwADHyVwK6RjcG
	 mZa7EZrRwqbr0vRpo+ErLic3kzZDLnmjNxU1oOeKohXwWfk52XawmCvjtotCxqTTYwkzY
	 Uq4j8lXnzzcIbu+jFShvhYB/nMD2uOPB76scodkUOQYEwHBfD2sdcZG+++Zd1xXU3MI+0
	 7jJQHU5ZWHdY8vbqsiTfw2Gi0BckD5QGhaSA6A/KPykMVzAYdVMvitD4acOUOBMC2j01D
	 /VIWaseTpUFpbTQADBRWa/LO1dSObRh9PtD7iIiMn0R0c8/NHeZGVHYuMRYEfXcvCnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ciklPKWJvzIHqMlwB7uuSnA28qih0kqUDmvYVLtgOZk=;
	b=f7LVepAHf+7YNgn1rRmLhlrtStTQGyzVO+7pw2lLg8Qi97v8kIhhD0MRsQB7HvKsSimY
	 fjeHlos8dtNWdE9l1OsbOnDv95BrHddjFmQmtxlo9QhfJvFuegDNAmNKiBizvHV8Cfrmp
	 YCKg4++rpnc56+pTGiPOd4uZR8vq60GvrZalzuL2wpbrNEJhwy++pt60YmCZSGdAZJ2f/
	 LfPQGvcXu8uhDXArKy6GXIvkPRXytDNM8tLFLZiPUhSXBVnlFR4ABVCP58Z3DJFG6cUbW
	 CyafZmwPp/NQpMJl+xFaMSPd1WJd0uni4ZzBaSOGIm2okAChzFKr16vMsde8eUlw/SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFUO7adC;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE404606A320
	for <cgroups@vger.kernel.org>; Tue,  1 Dec 2026 02:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE404606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFUO7adC
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cdb2893531bso5931491a12.1
        for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 18:22:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796091738; x=1796696538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ciklPKWJvzIHqMlwB7uuSnA28qih0kqUDmvYVLtgOZk=;
        b=pFUO7adCKunNB41ZymV7HMfn3N9MGcV7Gam3cmbTVpNMpykINSY/+ODmHBBCCBrn9H
         AVP6oSMy67mJGtkZAHilB8jrZcNKYMLuKN1p3uWdffT1RzeVRUcYBlbunYeNVl69USKo
         aaUOeMnGuXPnVnyVubzLMgIg+3PWfJ70fTInupu4WH0Z0tlw48QdoS58Q5YXGqXscmqF
         bd8I58wx2E7TDip8zP/liR3q3icPpqnFOzhfmNqMkltqfSJJBUV63f60bdpci+g4Z9IJ
         BWbxTWOe/jNZXuNXcCNpic5RwLWODBe7NzzP24YHpC5b7pKU23Wn8XmOdONdH+Hi9Cmj
         rYfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091738; x=1796696538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ciklPKWJvzIHqMlwB7uuSnA28qih0kqUDmvYVLtgOZk=;
        b=BNGYG1PwiEnDWE6jDYtMYZ2mX1bNdxdHDFYK1OVRzFI3btjm7Uh2c4i1PIaY/nLl1+
         oRjDtkVSN7j/S8PcIsC8kOSXQsQ450SIpY+UZNoKkqiqdsffddkyEISDh0ZSOLL79VET
         BU6dvXK6J2IXV3KVWUr5fBywubHnijJFYg9QSZvKz0VV7KTFZhwNuGTkDttNEfJxiAl8
         eWeBIyTGS7T5bsSs9vWhY3TW05PXgBg09/j8Ys54Ts2muvbvIaRaUK8OY3nPMLF1am9N
         LjTG97CNZ05JoNbuln60udSz9gVspkoxWzi3lhrOWoKk4P10W8gS8Zh1FqRKdcnN3YAM
         NzFQ==
X-Forwarded-Encrypted: i=1; AL+hErEy8dmnjYNRsYhwde5zANNvr6mw1QoB1Y1QBFIovXdm+S7E7H8hM9JfXO+xiyIC5ijLG0CoNvDN@vger.kernel.org
X-Gm-Message-State: APuU4Z9qbAfhYDups4wLwPAaoJxtH3AlqPw7Z2j2oQbVzWa6PsPQbao/
	4LcuSJsdOKds7zkokJwyLDPNMei8tVKDlKqn44CCKf5dMdVIoxuimqFx
X-Gm-Gg: AZFdTZeYD//eo/KcVtyZ0CYIUxn5D7zf7/paCLMsrFwN5JPspWbNVwn5p3NjM5oRtaf
	An32J0+9piYoW0+2p59x458D24DcmioSVOvJ5H5nClHVVOGRFoht+PWQxyzTbPhwLTvPDM3ahNg
	D1CSuY7bys+LsvNbosRagqZ+wX2Spd2lhuhwEw29VN8OnNw34aus/sep9zhrxE3fWlE0dT90Rsv
	aJMkCUo0jGLJSC2P2n70ZLDppc7Zu2tuERjJ3mAS7F1N+TzhfAycZ9ShFfMoXo2QLBwIbq4yp9d
	+kr+qvvxqARGbLqR1JHNZUkSVXE0/X1v624pWMI4owjJNIbTVbZSlOBUQO5Y2dupLOXfBoqIzkL
	Yv9cB5UB3vAXAiyovnqO8XXZN1cbwUB+Rav4M8XMFQyDLln64aCKT9HPEhmZcVctut60T7lq2LB
	3LWhnK67Y3u5/eLb5B8x5pCaAqx9vkAcHcUCGy/iGSs8x3F50kVSyPmX3Rl+OEjcePtZkOzKBID
	vlgrZe2BDK1QiSYmTdrt25GkPkegqUWKcjvCSR6ZddawWo0U/RJBWSqcoas/aJ98LDazIJihgZl
	iMQbc92YfJrjFjN2FzCVSDrsBiAF9+i6I9jKGCHGVBVysLYbQv/RIMIUtdqIzFspxRz1NStb4TK
	VFs0eAUCt9kEAdh4tdHATyT63H1+fgTi7mL2mATmZzg==
X-Received: by 2002:a17:90b:268f:b0:3b0:d0c5:c110 with SMTP id 98e67ed59e1d1-3b41c95ce7fmr34345709a91.56.1796091737965;
        Mon, 30 Nov 2026 18:22:17 -0800 (PST)
Received: from LDYT9Q2G2M.pvgl.sap.corp ([2a09:bac5:cad0:1caa::2db:4c])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d05782asm18051921a12.24.2026.11.30.18.22.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 18:22:17 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Tejun Heo <tj@kernel.org>
Cc: Zhiqi Zhang <zhiqizhangg@gmail.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v3] cgroup: Preserve sign for fractional input
Date: Tue,  1 Dec 2026 10:22:11 +0800
Message-ID: <20261201022211.7609-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261126065958.89207-1-zhiqizhangg@gmail.com>
References: <20261126065958.89207-1-zhiqizhangg@gmail.com>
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

cgroup_parse_float() used to parse the whole part with sscanf() and
accumulate and round the fractional digits separately. The sign was only
carried by the whole part, so "-0.5" was composed as 0.5 and "-1.5" as
-0.5. If the fraction rounded up to a whole unit, "-1.999" at two
decimal places was composed as zero.

Callers such as cpu.uclamp.* and io.cost.qos reject negative parsed
values. Losing the sign lets negative fractional input bypass those
checks and be accepted as a nonnegative value.

Read the leading sign once, after skipping whitespace, and let the whole
and fractional parsing operate on an unsigned magnitude. Compose the
scaled unsigned result with overflow checks, verify that it fits in s64,
and then apply the sign once at the end.

This also catches a large whole part that used to wrap during composition
and be accepted as a small positive value.

Extend the cpu.uclamp.min parsing selftest to cover negative fractions,
rounding across a whole unit, rounding to zero, long negative fractions,
and whole-part overflow.

Fixes: a5e112e6424a ("cgroup: add cgroup_parse_float()")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
Changes since v2:
- Read the sign once and parse the whole part as an unsigned magnitude,
  instead of fixing up only the fractional part after signed sscanf().
- Add overflow checks for whole-part accumulation and scaled composition,
  rejecting the large whole-part wraparound case reported by Tejun.
- Add a cpu.uclamp.min selftest case for whole-part overflow.

Changes since v1:
- Rebase onto cgroup/for-7.4-fixes at 05afa0c55015, which includes
  4ac4766e93f3 ("cgroup: Fix divide error on long fractions in
  cgroup_parse_float()"), as requested by Tejun.
- Extend the existing cpu.uclamp.min parsing selftest with cases for
  negative fractions, rounding and long fractional input.

Validation:
- git diff --check: clean.
- scripts/checkpatch.pl --strict: clean.
- Built and ran a small userspace C harness with ASan and UBSan for the
  parser edge cases, including S64_MIN/S64_MAX boundaries and the reported
  whole-part overflow case.

I have not booted the patched kernel to run the cgroup interface selftest.

AI assistance: I used Codex to adapt the fix to Tejun's v2 review, prepare
regression tests, and draft this revision's description.

 kernel/cgroup/cgroup.c                    | 38 ++++++++++++++++++++---
 tools/testing/selftests/cgroup/test_cpu.c |  7 +++++
 2 files changed, 40 insertions(+), 5 deletions(-)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index f6df192417..c94e7488cb 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -36,6 +36,7 @@
 #include <linux/magic.h>
 #include <linux/mutex.h>
 #include <linux/mount.h>
+#include <linux/overflow.h>
 #include <linux/pagemap.h>
 #include <linux/proc_fs.h>
 #include <linux/rcupdate.h>
@@ -7541,15 +7542,30 @@ static u64 power_of_ten(int power)
  */
 int cgroup_parse_float(const char *input, unsigned dec_shift, s64 *v)
 {
-	s64 whole, frac = 0;
-	int wlen = 0;
+	u64 whole, frac = 0, scale, abs_v, max_abs;
 	unsigned int i;
 	const char *p;
+	bool negative = false;
 
-	if (sscanf(input, "%lld%n", &whole, &wlen) != 1)
+	input = skip_spaces(input);
+	if (*input == '-') {
+		negative = true;
+		input++;
+	}
+
+	whole = 0;
+	p = input;
+	if (!isdigit(*p))
 		return -EINVAL;
 
-	p = input + wlen;
+	while (isdigit(*p)) {
+		int digit = *p++ - '0';
+
+		if (check_mul_overflow(whole, 10, &whole) ||
+		    check_add_overflow(whole, digit, &whole))
+			return -ERANGE;
+	}
+
 	if (*p == '.')
 		p++;
 
@@ -7565,7 +7581,19 @@ int cgroup_parse_float(const char *input, unsigned dec_shift, s64 *v)
 			frac++;
 	}
 
-	*v = whole * power_of_ten(dec_shift) + frac;
+	scale = power_of_ten(dec_shift);
+	if (check_mul_overflow(whole, scale, &abs_v) ||
+	    check_add_overflow(abs_v, frac, &abs_v))
+		return -ERANGE;
+
+	max_abs = negative ? (u64)S64_MAX + 1 : S64_MAX;
+	if (abs_v > max_abs)
+		return -ERANGE;
+
+	if (negative)
+		*v = abs_v == max_abs ? S64_MIN : -(s64)abs_v;
+	else
+		*v = abs_v;
 	return 0;
 }
 
diff --git a/tools/testing/selftests/cgroup/test_cpu.c b/tools/testing/selftests/cgroup/test_cpu.c
index 369d4930c1..b622f99796 100644
--- a/tools/testing/selftests/cgroup/test_cpu.c
+++ b/tools/testing/selftests/cgroup/test_cpu.c
@@ -819,6 +819,13 @@ static int test_cpucg_uclamp_parse(const char *root)
 		{ "50", "50.00\n" },
 		{ "0.125", "0.13\n" },
 		{ "0.999", "1.00\n" },
+		{ "-0.5", NULL },
+		{ "-0.005", NULL },
+		{ "-0.999", NULL },
+		{ "-1.999", NULL },
+		{ "-0.004", "0.00\n" },
+		{ "-0.5000000000000000000000000000000000", NULL },
+		{ "-18446744073709551615", NULL },
 		{ "100.01", NULL },
 		{ "abc", NULL },
 		{ "0.5000000000000", "0.50\n" },

base-commit: 05afa0c55015b3c7f3c2136dde7fbcfe5195b21f
-- 
2.54.0 (Apple Git-157)

