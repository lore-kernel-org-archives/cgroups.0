Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307374;
	b=Sc+0DsWCtt7t1/tOKmZ6Gm2GcN9NCxCEVJ7064xkeO1FqWW9EIAHa7VFxSypMw7iqquA
	 6Q6EJyUpsWIY7ITOVY+oRyf5Hk2wwn1sNrj54UtIP0LGcrI8VAZJtJIwqdy0jwHACWp21
	 D3eccklzCBAnb7o8LI7XF5NsIRXinwUM5lx8R015lDQ0D2gCfy8LG+Xje1W6yu9I926SG
	 Emv2Rt/AzpNGLVwln17+g8lBYT3qh7c2L/l8QftImDOkjTVZFoUPYoHdXBQ/E0JxgOr98
	 re3MkwRAoN4VUpLP+kNRmkx3n4rILLfn7XEHzUu81Vd+U+Y9Z1gMUsepd4W5gFZMTyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307374;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:
	 Feedback-ID:X-SES-Outgoing;
	bh=N6BVm6QdhTMYqjd3cE/FP2VV3dHiTk1XR4qzXef9T3g=;
	b=cevkKicn7OhHpsX0v/B5eodijTfNjrp4u4rXGCwA/xL/ODZGtj95CXB1uBm7vi1PnvGd
	 mP2RZtyNOhrO/gYAVaSoUoub8JWM1TMcg6GdOwHBTG/R+Nemous40S2UUUOb8hGVFSWQg
	 kzxmg4QbyR8NvOV7ZRnaAm0/ny4vPyDYk8Q9ZqovgPg5r+MpPOdb55xZtWa3FxzxCiLti
	 Gwm+rtrJU1Bu7UqctWZcYCZxaF1wgDaI/cvCu1Ek9uykvBq3XyyySyMYhwuSzNkRtCB04
	 hMt9oSYbBvOUf48VsnTvXpMls3CohUTBNRPwHvO3SWhW3MqEP4IchMhk0bxTAyyI1mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunation.studio;
	spf=pass smtp.mailfrom=send.lunation.studio;
	dkim=pass header.d=lunation.studio header.i=@lunation.studio header.a=rsa-sha256 header.s=resend header.b=WOjOOQEi;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=RjPT6D5J;
	arc=none smtp.remote-ip=23.251.234.59
Received: from e234-59.smtp-out.ap-northeast-1.amazonses.com (e234-59.smtp-out.ap-northeast-1.amazonses.com [23.251.234.59])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAE4606A31A;
	Sat, 26 Dec 2026 17:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAAE4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lunation.studio
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.lunation.studio
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunation.studio header.i=@lunation.studio header.a=rsa-sha256 header.s=resend header.b=WOjOOQEi;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=RjPT6D5J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=lunation.studio; t=1798307372;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=t1p22oJbBAX4Gpft1yRwXiIgo4mftKDTFUzsXGrMNMI=;
	b=WOjOOQEiZU2l0v0XoztLYEJ6ywdrV404v1bLdDT2hjRjkUfqoEUn//KkUU2wblrF
	0IkGgNLMim8zSd5pQY8g3jBsub5TiQC+LJA6MgT6YaWMgQKGbtG1NqlCk6qUvAr4G7u
	t8hsqSt2qRGyGT+zqkNJTkfT0XYF1g66HIf1Oip8=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1798307372;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=t1p22oJbBAX4Gpft1yRwXiIgo4mftKDTFUzsXGrMNMI=;
	b=RjPT6D5JnLheVwlAqiCwYM8WOM5DIj/vddmsBP2zvtIK9SYO2Q7SwzW1/xG6A2I6
	O0vCyfsAkei/BjOf1pVvunFcfVCScP/iJGPWSh3igN2E12k1mbHilBRjRO0pjif8JDv
	62I0ZjN8fyziGiN5OwQ/WJeaRycLrG69q37eL9+M=
From: Hakana Shiomi <hakana@lunation.studio>
To: stable@vger.kernel.org, gregkh@linuxfoundation.org, sashal@kernel.org
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, 
	ridong.chen@linux.dev, lulie@linux.alibaba.com, 
	harshit.m.mogalapalli@oracle.com, cgroups@vger.kernel.org
Subject: =?UTF-8?Q?Please_apply_94a4acfec146_=28=22cgroup/p?=
 =?UTF-8?Q?si=3A_Set_of-=3Epriv_to_NULL_upon_file_r?=
 =?UTF-8?Q?elease=22=29_to_6=2E12=2Ey=2C_6=2E6=2Ey_?=
 =?UTF-8?Q?and_6=2E1=2Ey?=
Message-ID: <010601a2b378dc61-abaf0e28-7afc-4f3b-a50b-d006967435f6-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Sat, 26 Dec 2026 17:49:32 +0000
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.5s3LUivQcKxw39YuGWUhLwgUYmgp2ZgpsuqlW0EYDcrAa3wJLWvT6iHvgUkgap+x+0eF/sqKYiGHPSbmn0SvSATEUcZKTWHjBWrQehRvrhN1ZG631LF7l1PLGbbgIo9/p7cmZrKFGmyLPXqWhFEH8fgBflTfHjHsGs03dc7+r2tyLbOrqW43u8joCiNMZQIZ:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2026.12.26-23.251.234.59

Hi Greg, Sasha,

Please apply this commit to 6.12.y, 6.6.y and 6.1.y:

  94a4acfec14615e971eb2c9e1fa6c992c85ff6c6
  cgroup/psi: Set of->priv to =
NULL upon file release

It has been in mainline since v6.17, so 6.18.y and =
7.3.y already have
it.

a5b98009f16d ("sched/psi: fix race between file =
release and pressure
write"), the fix for CVE-2026-52991, depends on it. =
That fix makes
pressure_write() check of->priv for NULL. Without =
94a4acfec146,
cgroup_file_release() frees the context but leaves of->priv =
pointing at
it, so the check does not catch a released file and =
pressure_write()
uses freed memory. 6.12.114, 6.6.160 and 6.1.191 got =
a5b98009f16d
without it.

Harshit Mogalapalli pointed out this dependency =
in May, and the fix was
dropped from the older trees [1]. Philo Lu sent =
both commits as a series
in July [2]. It looks like only patch 2/2 was =
picked up later.

I tested unmodified 6.12.123, 6.6.166 and 6.1.196 with =
KASAN (arm64,
QEMU). One task opens memory.pressure and writes a trigger =
while another
writes 0 and 1 to cgroup.pressure. All three report a =
use-after-free in
pressure_write(). From 6.12.123:

  BUG: KASAN: slab-use-after-free in pressure_write+0x1e4/0x2c4
  Write of size 8
  [...]
  Freed by:
   kfree+0x170/0x348
   cgroup_file_release+0x100/0x120
   kernfs_release_file+0x10c/0x248
   kernfs_drain_open_files+0x214/0x350
   kernfs_drain+0x2c8/0x420
   kernfs_show+0x194/0x270
   cgroup_pressure_write+0x1d0/0x354

With only 94a4acfec146 added, the reports are gone on all three. It
applies to all three without conflicts.

6.6.y also lacks fadeedd7cfc5 =
("sched/psi: Create the psimon kthread
outside of cgroup_mutex"), the =
follow-up fix for a5b98009f16d that
6.12.y and 6.1.y have. The 6.1.y =
backport applies to 6.6.166 without
conflicts, and the same test passes =
with both commits.

I used an AI assistant (Claude) to find this, run the =
tests and draft
this mail. I have a reproducer and can send it to you =
privately.

[1] https://lore.kernel.org/stable/8a06c5c3-8f7a-4252-a3b1-0c0d=
812e2654@oracle.com/
[2] https://lore.kernel.org/stable/20260715083245.=
32115-1-lulie@linux.alibaba.com/

Thanks,
Hakana Shiomi
