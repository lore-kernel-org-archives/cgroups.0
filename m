Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195863;
	b=AzbmPskdSnHQ/J8qtGamL6U3O7oHLW9uFks9/YP/6GwFap5CjU/MKQ4Fn6u2Fy5HokoC
	 IqUk5mKdVZqPthJ2Tc+ceZp7qLf2ziepTO/eaXQP7P1RJSHAY0RACymV3Dyqrlvm9YY0f
	 hL8iB9WYJ6Vii4zqsS1aGbq+rb7N8coZHULZvO0Wbiz9zlUAs+JAxpaN5HH1euL6ogO11
	 Ha2kb0XQDNRVnWLVz0+BENiT108prmhznfJ+jz3gKbCzeXMj5bUtTy4O+ogs8xXqV3C0d
	 ILl3q3QvlZqjvwz6oR5PNDsR0UuEh9+22GcN8ysVLizVCwyEhzr0uGYzYc98Q+k94GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RpfmEsV1nPJ3JoShWyRC/1BCl4e2C7MZPAJx0k7tgrI=;
	b=ZJBAGASVJcjeK9P+j8B85TJ6pxvyuDmcMEFk1UqZeyKqSV0OqBBufmfRw08Lpv9XNcxt
	 Od7wS04Giqw4y1URJjw6JqiU6z4eEQDcrHtD1ypjTodPMIcG8NzbUl+gwVVxEHlTfyMiF
	 n9oQq1V9awboqwChL1a7g1MZbK86r13h6J/wGIqkOAIOiHXaGKmTEtqdoPl/X0B34HR64
	 FW/F/yCWuwFyDHkcxrBxPZu1Zisr2dlwVCwG49PmU0xul6e2uv+KQMDsEF+5QvV+qYC8q
	 4Yc69Qr433BM93pECyhPpeufs9X82pWUUMevK/uU4+0EyymjTdHgd/Rgso54J87GNrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fiQIFMXA;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DBF606A322
	for <cgroups@vger.kernel.org>; Wed,  2 Dec 2026 07:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0DBF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fiQIFMXA
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f11330e550so28909715ad.0
        for <cgroups@vger.kernel.org>; Tue, 01 Dec 2026 23:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796195862; x=1796800662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RpfmEsV1nPJ3JoShWyRC/1BCl4e2C7MZPAJx0k7tgrI=;
        b=fiQIFMXAOsLLgrx4bjlonPRQ8QQr3iSn0yDbYAyiLwDqmRjxgr59iPsDsgaDitiPWB
         6rQhyexdSyrCf2UyUcPfr/Pdj76zv4mFOuqHNhFpHyupXAGeVJYK9BsK82XULqh/l38s
         NFvQAc2G8wELt20tjb1tSyWzoP1NklKRakBS5zo/80IMQLAkreCGQFD9sBnbSdXu9HnO
         5vcLBms9XIquXcJgl7p6eeNvzga7mAuA6wG3CHsUROpS4RoWlW5K83dK7fW50NFzcgc7
         IV7E3yd4VkkD+03KD4ZwXhO83wHiG/GS9i9n8aQndvAnFbm629TippMFdR7YE0LjvWNN
         vq+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195862; x=1796800662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RpfmEsV1nPJ3JoShWyRC/1BCl4e2C7MZPAJx0k7tgrI=;
        b=H2D3rd3OCy/R8GbBD0ze9BnjO5405efhYihRHZNlVv+uFFBf4Y4iHVG1lxQN4ZGc2b
         CAZSiAmSZriH3KelSd/T3aqq3eUU1zVeuZ+TKgb3myaDaTBcmhiUNLAhO+xsapy8/2ZI
         9cZ4dHBWQ7HnOiNkopir24C4ct2EvkN8jJQtATknTz9zRF7yivMXlY4ljZBMKCqHnP8D
         6Yc//8O6g7t2gXrhCcEQEpetyOJI4r3/iHELTRukPgtvYZs65e2Qv8jWz/cDFm3/3ded
         mZ8UceOmH8ufb6iS3zQVbwqSEq7I/IXOuTp4ZA3WzakWx4wvljUEy+Jr3cymI0L/c2jB
         Gm9g==
X-Forwarded-Encrypted: i=1; AL+hErEWEb0fJxJ0lXpDihGsQp8r+RNwRuUS3mobI+XNuOKP1zp4s04uijE/xpwKEghNart2JuwRI8bi@vger.kernel.org
X-Gm-Message-State: APuU4Z9JSOSiYH1+A4T9Nfkjrqq6Ie7/RwC3bfvjiYRWLIBCJqnCJhoA
	llOmTGxsGhXGa6jve9kVW/+N0DymP+kG4sr/kJdP/nb2NIAtPNha7y0f
X-Gm-Gg: AZFdTZeuO1R23hWZ2izUFy7vycsjpex6zf/VkvaHS7mLXiF+tTkLa3qETOJPaCCa3WA
	bWBFZ518U41tWQR+NILkKJR2tzwlbEc4FDv/TB/FughpxTKgsoBIHAaNPY3KkPpwHNUWbqRZc9V
	GrkJcR9ropvUIhmlso6lKMGzn6LkfaJKYf6kLH7BowQm+araVR4SVG9ryuo28xx/Jp7l2MjHKvH
	R/7gS+rJUfBqmFCYUK7Fd5oi6ZI78tohUgXpRy8gFbXQh96bzA6y8pDUUkPj6iGeAQToy1Eb4r/
	+ZrjaC77RCr4WttkZpNo/DwwFejMCqIaRlOVSpLo7JICSKGhTZlIwHNc0oah7yo3mGVnUcH3oRt
	LmYiGOvAFLJTbowwCLlFR/axepuiMUAowa6/FmHx64HEd2D/HyaV2e8n/e4109asIobqUzIFDf5
	y5I+b2CvXbcYeY3Z09pV+ZMp47/XNbDitriqSYu8cwNovibZSGOAEmLrSseFzUYHF5u2lNq6rzG
	EOjNjqywpTWWbo7jz+1WLYnC9Yfh/salkyZXSdV+md1j6eJ2s+lMK+LiviYJyx4sT0Qb8yZ4ZxJ
	M1wicuyO2eZ2gIdAvS2jrhVB1MIVxvmQC+X9A3grCCMWnRInIbfkJGwtQ9Sp8/Rqhd92YBRir2y
	T9Zjvlf/DyKkW5hm7g31QKg==
X-Received: by 2002:a17:903:41cd:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f03ef5a3ebmr410143645ad.3.1796195861850;
        Tue, 01 Dec 2026 23:17:41 -0800 (PST)
Received: from LDYT9Q2G2M.pvgl.sap.corp ([2a09:bac5:cad1:1d37::2e9:103])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1207f1sm196414695ad.64.2026.12.01.23.17.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:17:41 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Tejun Heo <tj@kernel.org>
Cc: Zhiqi Zhang <zhiqizhangg@gmail.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Koutny <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v4] cgroup: Preserve sign for fractional input
Date: Wed,  2 Dec 2026 15:17:33 +0800
Message-ID: <20261202071733.4873-1-zhiqizhangg@gmail.com>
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

cgroup_parse_float() parses the whole part with sscanf() and accumulates
and rounds the fractional digits separately. The sign is only carried by
the whole part, so "-0.5" is composed as 0.5 and "-1.5" as -0.5. If the
fraction rounds up to a whole unit, "-1.999" at two decimal places is
composed as zero.

Callers such as cpu.uclamp.* and io.cost.qos reject negative parsed
values. Losing the sign lets negative fractional input bypass those
checks and be accepted as a nonnegative value.

Read the leading sign once, after skipping whitespace, and parse the
whole part with unsigned sscanf(). Compose the scaled unsigned magnitude
with overflow checks, reject results above S64_MAX, and then apply the
sign once at the end. This also rejects a large whole part that used to
wrap during composition and be accepted as a small positive value.

Extend the cpu.uclamp.min parsing selftest to cover negative fractions,
rounding across a whole unit, rounding to zero, long negative fractions,
whitespace after the sign, and whole-part overflow.

Fixes: a5e112e6424a ("cgroup: add cgroup_parse_float()")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
Changes since v3:
- Keep sscanf() for the whole part, using %llu after reading the sign,
  as requested by Tejun. Whitespace after the minus sign is accepted.
- Check the composed magnitude against S64_MAX for both signs and remove
  the S64_MIN special case, as requested by Tejun.
- Add cpu.uclamp.min cases for whitespace after the minus sign.

Changes since v2:
- Parse the sign separately and apply it after composing an unsigned
  magnitude, with overflow checks for scaling and addition.
- Add a cpu.uclamp.min case for the whole-part overflow reported by Tejun.

Changes since v1:
- Rebase onto cgroup/for-7.4-fixes at 05afa0c55015, including
  4ac4766e93f3 ("cgroup: Fix divide error on long fractions in
  cgroup_parse_float()").
- Extend the existing cpu.uclamp.min parsing selftest with negative
  fractions, rounding and long fractional input.

Validation:
- arm64 defconfig and W=1 kernel/cgroup/cgroup.o with GCC 13.3.0.
- Built tools/testing/selftests/cgroup/test_cpu.
- Ran 221,127 userspace cases against extracted kernel parser code,
  including the kernel sscanf implementation, with ASan and UBSan.
  All matched an independent integer oracle. Compared with v3, the only
  differences were accepting whitespace after the minus sign and
  rejecting magnitudes that would require the S64_MIN special case.
- scripts/checkpatch.pl --strict: clean.

Runtime validation:
- Built and booted both the base and patched arm64 kernels under QEMU.
- Ran the unchanged test_cpucg_uclamp_parse() from this revision. Its 19
  cases passed on the patched kernel; the base failed on "-0.5".
- Ran the same 198 additional write/readback checks for cpu.uclamp.min,
  cpu.uclamp.max and io.cost.qos rpct/wpct/min/max in both guests.
  The base failed 68 checks; the patched kernel passed all 198, including
  exact errno and unchanged state after rejected writes.

AI assistance: I used Codex to adapt the fix to Tejun's review, prepare
regression tests, and draft this revision's description.

 kernel/cgroup/cgroup.c                    | 25 ++++++++++++++++++++---
 tools/testing/selftests/cgroup/test_cpu.c |  9 ++++++++
 2 files changed, 31 insertions(+), 3 deletions(-)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index f6df192417..e9625c92c3 100644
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
@@ -7541,12 +7542,19 @@ static u64 power_of_ten(int power)
  */
 int cgroup_parse_float(const char *input, unsigned dec_shift, s64 *v)
 {
-	s64 whole, frac = 0;
+	u64 whole, frac = 0, scale, abs_v;
 	int wlen = 0;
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
+	if (sscanf(input, "%llu%n", &whole, &wlen) != 1)
 		return -EINVAL;
 
 	p = input + wlen;
@@ -7565,7 +7573,18 @@ int cgroup_parse_float(const char *input, unsigned dec_shift, s64 *v)
 			frac++;
 	}
 
-	*v = whole * power_of_ten(dec_shift) + frac;
+	scale = power_of_ten(dec_shift);
+	if (check_mul_overflow(whole, scale, &abs_v) ||
+	    check_add_overflow(abs_v, frac, &abs_v))
+		return -ERANGE;
+
+	if (abs_v > S64_MAX)
+		return -ERANGE;
+
+	if (negative)
+		*v = -(s64)abs_v;
+	else
+		*v = abs_v;
 	return 0;
 }
 
diff --git a/tools/testing/selftests/cgroup/test_cpu.c b/tools/testing/selftests/cgroup/test_cpu.c
index 369d4930c1..b8105bb000 100644
--- a/tools/testing/selftests/cgroup/test_cpu.c
+++ b/tools/testing/selftests/cgroup/test_cpu.c
@@ -819,6 +819,15 @@ static int test_cpucg_uclamp_parse(const char *root)
 		{ "50", "50.00\n" },
 		{ "0.125", "0.13\n" },
 		{ "0.999", "1.00\n" },
+		{ "-0.5", NULL },
+		{ "-0.005", NULL },
+		{ "-0.999", NULL },
+		{ "-1.999", NULL },
+		{ "-0.004", "0.00\n" },
+		{ "- 0.5", NULL },
+		{ "- 0.004", "0.00\n" },
+		{ "-0.5000000000000000000000000000000000", NULL },
+		{ "-18446744073709551615", NULL },
 		{ "100.01", NULL },
 		{ "abc", NULL },
 		{ "0.5000000000000", "0.50\n" },

base-commit: 05afa0c55015b3c7f3c2136dde7fbcfe5195b21f
-- 
2.54.0 (Apple Git-157)

