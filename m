Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798624960;
	b=1/8jj7z00ysRugMHOFOD0gWQpcM0l1Ve+jvo9et1LGQ8L87mQOjhBcnmm9YZXfzPiWua
	 bt998gjBqM2XTBNqMSX6w7X6XDWOS5DClI5CO/lWUnlOkHLS6zAR1nqIG4VqeVTTuE+w6
	 z0uHvRD8zMLZ5Ho+u5XouJMf5JxUIVTb4FSoRQ3H9HHvt88B2vys9+is84lG/lu3Vp8l8
	 xCaQip1wJyJ6+F5AIYXLtjeqS/W1nl8qR9Tyk7owsr53iTkh41sjs7LmGQmD/thPMUWWj
	 xw7Uh4O9kHFG5a805KSZpyHLRi3SGPQxQV3W86sPUKylyzoZici4c0/kuOnKeuOFcPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=Sb2FGpp7xRhFbSTw2imC/I7GnVirkvk2a0UgZm9Knv0=;
	b=Vfx4tfaL3pjU2ipNOju4GAdfNHG4MzdJUMPaXa0/dnzjqPLM9NIgUcopIvYgLt7mQLPy
	 W1a2SfFXLCv/z0SF7ngXlfff0DPjP/lNwWLmGwDJ1JNoWuTonndaNz1QwI7pgd5Oc+gyq
	 M0ihAmzZePGB4Axz4082z/7IDb2GCmwNreGmWcBeqmoXM9N5TKh6D3KEwSnxksOkRFbdk
	 2idl4ql5Ghu73FL5aqxGYsReTBmaV3x1C44SYWtmDraYLMLv77DRkRuOxajTOrIsSgSnG
	 kurqMx2pYy49LZMGTfuuwTPx+rzlC9wyUnqusU+ayEP5eONAottcoa3zpN3E3d3xUCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=MGaRwL02;
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AECA3606A68D
	for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 10:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AECA3606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=MGaRwL02
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU9mokn894956
	for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 02:02:38 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=Sb2FGpp7xRhFbSTw2imC/I7GnVirkvk2a0UgZ
	m9Knv0=; b=MGaRwL02SgvncDLp9Xzt3+daLVFuvCTqkxo3hKmtIik4k7pv8CuhZ
	QFP6WOgDrAn3s2iyYQle26Luf6uEsgMBSGlWbXUX27keo0SGJ7Tx2m0sITRKunKy
	0EmEmfwuAgNxVOO6g8HuHrouEWHdC52xrDXtnBW5zyKhrgiaoNzbmM9YZy6omrT0
	nnOtGHg4ibuL6Mj+pKksebQUi1IGmgrv1pSRFuoJlYmQgjcnKR6Fx9YbD6Ckznqw
	/zmiwwe0htSe+YxxA6+/tIEtHKLbSmT5V1J7CPbwNWLIU82F6lDVrRc2BUbmvnt1
	S6RVHBGtxj/keWcp3Ejez5g2IPklPC9ZA==
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jvpd71xvt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 02:02:37 -0800 (PST)
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6df777abfb8so1107369a12.1
        for <cgroups@vger.kernel.org>; Wed, 30 Dec 2026 02:02:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798624956; cv=none;
        d=google.com; s=arc-20260327;
        b=O3BSlqTxLfsvZHuFN0TLIfJgTcxVHcW9TwPHyxsrF9OCNPnoDi4KkzFm2SK8qNJ0WE
         C3bOi3S6BDxKLDnpFKwDJiOmwlFxAoZiRMq4XRP5D8oIQVYsWbiLJWKVX/sJzcJtc0Fo
         YStWWCqzJJktIB2VQLHwFixTB1Tg3Xd07VdFKHTJFu23stvc8tfMM5/3QMDQL6/sVRHS
         W7GCoR0phoUzny4R1MAgliJitmD3zSwX5NzXVIH9xLEuLwCfraYX61MDXIa8fuPcsWal
         O/HLz7Hs9YVywKVGS/w/MdflHb3HWo9Wvu+mgZK7BCMW2Noqpop9FYzs0BYK9usjdLTF
         tGBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=QIqC52CctedlBQJpN8p00Uup1yQqyoAki30ZzvZuTCk=;
        fh=+xGj0OIhbI0AX7VHOVFQxrhtpHtHmoEMSds2rJGhqF0=;
        b=sN0WCjfD1cFknqotKghLgNIgQGlOwxDHA6KFusWQbNV2dC2gTY/Y5BDVXvdVa76qPA
         2gY4oF5eBk59oMyQKQyNEoJ/ekg0pM5a8D7e2SJ3gK1rkIUDKEbAAXHAJ6OT33oizh8z
         GupMcOBz3aR73S29XVsApFUMKThsuj4BjKH+HMUjvvAhPjZWHuWl/Wihi1sINL8UwwjS
         V9cPbTzYZeFkjhW4xc1BSyw0iPBS6Cv/VW4dXepPj1Qen6L0c0cRxQR6sZeuT3eCL88E
         o/WXYSeg6ruNPAAtZR3SMp0dEsi5et48vVTBTgK5GESWJlu4+9HbY6Kg2+DqqtZTadam
         7UHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624956; x=1799229756;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QIqC52CctedlBQJpN8p00Uup1yQqyoAki30ZzvZuTCk=;
        b=Mu0R+2PwtOipetJ6aW5mq2GYqPIZ4kVKDELJIm6hAq9bVqi1VZZtSmN5/Ah1aNfCNM
         MafWDOBi11QVYfu0SmmETGe4zi5zC9e1UlvCgbGNDPu1Sclo257v5SKTf5vIpCd0AXKK
         esZGapV+3VB9n+zXFU3YbUSxJYU9QZZr3TZTqGwOjb2KYnpXCzc0rczaJA+p8LE9PAZq
         BZbc9OLDC99fTlF7RCYS9rbTnE9hBiOlYdZCziCa5iITyTHhut5NSTLRnM66FRpu6x+w
         tlu0u5DfFxzpot81JX/LKK8IZD8nGXHObQfZx8xQYGB9plCwYm9wZw6Lp7b/E4yeJ1+Z
         sXdg==
X-Forwarded-Encrypted: i=1; AL+hErFlY284GjK8h/uRUXsl1TpSwPSQzG8nOVA9w+MWXZgyKRTHezx8jP9LhZy5S3ruwt7Jy0CeMgH8@vger.kernel.org
X-Gm-Message-State: AB4q+uErCvRRhYZIAPavemVo2mIw07P6yzVgzcE11Zs80TqvguQIMsBa
	UrE3brzYVheFA6W5j+QELV269nbb5Ojmz+ypuU5FQY1VBi3Kr1HaYzVStWJLFJ1pFKNmIX4LzzJ
	obwXX2HvaFp+g/3XUKVuFxNBgqRdsTgQ/5NpBEtAx1prTcGzdPN507IHJuAcGpQa6tiTzAIN4k6
	CFdrNcOj/auRG/pe8p00DboQbm9R7UCUxh
X-Gm-Gg: AZFdTZdM/QKKQC+4P1zy+H4tfBcFTlQqwNl5eTlL9kV7I0clWcg5JNeYwZV1wKDcy0s
	nCr/3vf2qD2+TFtnbV+7MbIYHaiX7mQX0DhheGEnYpMqb3V5zo+N47BUygMBsmbSIK9Fqzy+kxa
	fcGiOpjqLOPr4PYWug9jc0ZNOSXWTWRJK8r4pQ/9wjj6GXP6ZX7uFBDNqnWqIUQ0jtlfnDKpIXh
	dDkhLjaNqYEIPt5Qy9DsvMqDCh5
X-Received: by 2002:a05:6402:2815:b0:6c5:d2a1:8a86 with SMTP id 4fb4d7f45d1cf-6d2fed37bb1mr13600038a12.4.1798624955982;
        Wed, 30 Dec 2026 02:02:35 -0800 (PST)
X-Received: by 2002:a05:6402:2815:b0:6c5:d2a1:8a86 with SMTP id
 4fb4d7f45d1cf-6d2fed37bb1mr13599986a12.4.1798624955398; Wed, 30 Dec 2026
 02:02:35 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230-zswap-max-recheck-v2-1-de8b4ce86f06@samsung.com>
In-Reply-To: <20261230-zswap-max-recheck-v2-1-de8b4ce86f06@samsung.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Wed, 30 Dec 2026 11:02:24 +0100
X-Gm-Features: Aa3M54oJe5sFUwm7OCV5rCx5pbHxYw4HyaVmSU8bQZ08OhHOXwwIPwtEdN1Sx_E
Message-ID: <CAEmasaVHoVMJHtO2dp2Q4HJ3b+YbB+AF_+5x535z5WgvAuhVJg@mail.gmail.com>
Subject: Re: [PATCH v2] mm: zswap: don't add more entries than were written
 back at the limit
To: daejun7.park@samsung.com
Cc: Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>,
        Nhat Pham <nphamcs@gmail.com>,
        Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
        cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shakeel Butt <shakeel.butt@linux.dev>,
        Joanne Koong <joannelkoong@gmail.com>,
        =?UTF-8?Q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>,
        Hao Jia <jiahao.kernel@gmail.com>,
        "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>,
        Cai Xinchen <caixinchen1@huawei.com>, pdaejun@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: bodHapfIJp4pbEKbTmcFdX7_-EXGOn5g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNiBTYWx0ZWRfX7j7saSCXsBe7
 Pfid96mrTiyymORSZOgUMYGZku2zatjkUMrLsIDNTd5ciEdfBiKVqavX8IoBzjFkFjJNPsfWkiQ
 qITbv+cljLhNN5VW+I7DlAMEIcZtm8PR5YL9i3ibFF0F/fhg9RNEoIK205hgDQJrh0Yfp585X6X
 9TJgHd+M6etd7dVBsVqxR8vqEgoW5GSLX+LEGExYdxB+fH9LJ9N9tVR1IVT8GkzfaxGTq/P42EM
 3tPaKGmHosJVJzk64yRxD40LcLpKzvFSy8ZKeX/MIxGquQebZTNXPB7zvuPg9g3/2/dxwYFrsX/
 PMoVVFBZjSrvsZxXvPG7AZaRuPc/uPmMKkpbtRtD0exOe1CS9I+UmLYaN+wlR4D7IvhBFGL86+8
 e2ls4ZlCB3pySBVmGsm1P9t19BX8WAweHbBpMPrXBqPrZVIWyUbpYOZNcOfAzMxVV0zuv4swd8b
 6WCf5U/X9l2ADQz9GXA==
X-Authority-Analysis: v=2.4 cv=Gs3XaU1C c=1 sm=1 tr=0 ts=6b34d6bd cx=c_pps
 a=DTy5UCxgudPLKrSn28m7Kw==:117 a=FF_vu5OE-_R-ZEyj:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=crHB47gyY4rKiduisYu9:22 a=VwQbUJbxAAAA:8 a=hD80L64hAAAA:8
 a=cJ9wrIDpHV3x64BAcmgA:9 a=QEXdDO2ut3YA:10 a=VzYV69SsQLkmnS9OQLw-:22
X-Proofpoint-GUID: bodHapfIJp4pbEKbTmcFdX7_-EXGOn5g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNiBTYWx0ZWRfXzYjK/cmkUnTQ
 j9FS98Br5MhL1zvhUwxVNb6TMrAokWUEwlXw1QZHr19pqptFmihFJQymGL2LC98oXICb+3nRi24
 AKio2rS3k7OkQ2AFCIiYTGzvUAPeIXU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_02,2026-12-29_02,2025-10-01_01

Hi Daejun, Yosry,

On Wed, Dec 30, 2026 at 4:15=E2=80=AFAM Daejun Park via B4 Relay
<devnull+daejun7.park.samsung.com@kernel.org> wrote:
>
> >
> From: Daejun Park <daejun7.park@samsung.com>
>
> When a cgroup is at memory.zswap.max, zswap_store() stores the folio if
> shrink_memcg() wrote back at least one entry. A large folio adds one
> entry per page, so the number of entries can keep growing. With a limit
> of 16M, reclaiming 2G of 2M folios took usage to 260M.
>
> Store the folio only if at least one entry per page was written back. A
> negative value from shrink_memcg() means that nothing can be written
> back.
>
> One call writes back up to 32 entries per node, even if the folio is then
> rejected. With one node, folios of more than 32 pages now skip zswap
> until usage is below the limit.
>
> The check ignores the size of the entries. Usage can still grow when
> later pages compress worse than the ones they replace.
>
> Fixes: b7c0ccdfbafd ("mm: zswap: support large folios in zswap_store()")
> Suggested-by: Yosry Ahmed <yosry@kernel.org>
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>
> ---
> Changes in v2:
>
> - Compare the number of entries written back with the folio size instead
>   of checking the limit again (Yosry). Single pages are checked as
>   before this patch.
> - Drop the selftest, which Yosry found a bit arbitrary. Nhat, I can send
>   a new version separately if you want one.
>
> Limit 16M, one node, lzo, zswap shrinker off, 2G reclaimed, half of each
> page is random. Usage is the highest value read after every 64M:
>
>                                                     base   patched
>   2M folios, usage                                  260M     17.1M
>   256K folios, usage                                262M     16.1M
>   128K folios, usage                                186M     16.1M
>   2M folios stored in zswap                          25%        4%
>   256K folios stored in zswap                        46%       21%
>   128K folios stored in zswap                        62%       51%
>
> Usage can still exceed the limit in three cases, as before:
>
> - A store that starts below the limit can exceed it by one folio, for
>   each concurrent reclaimer. That is the 17.1M above.
> - Later pages compress worse. When the first 1G has 128 random bytes per
>   page and the second 1G is all random, 128K folios reach 379M and stay
>   there. 64K folios reach 189M and return to the limit.
> - The limit is lowered. After going from 256M to 64M, usage with 128K
>   folios is still 256M when another 1G has been reclaimed. One call
>   writes back at most 32 entries, which is what a 128K folio adds.
>   With 2M folios it is still 256M after another 480M, because the calls
>   first only clear referenced bits.
>
> The check for a negative value is for "[PATCH v9 03/10] mm: zswap: Store
> large folios in batches", which makes nr_pages unsigned. Without it,
> -ENOENT passes and the folio is stored: with patches 1-3 of that series
> on top, test_zswap_writeback_disabled then fails.
>
> No Cc: stable. v7.3 and later could take this patch, but I have seen the
> problem only in synthetic tests. Before commit 6f34b4126b8b ("mm/zswap:
> support batch writeback in shrink_memcg()") in v7.3, one call wrote back
> a single entry per node, so with one node this would reject every large
> folio at the limit there.
> ---
>  mm/zswap.c | 20 ++++++++++++--------
>  1 file changed, 12 insertions(+), 8 deletions(-)
>
> diff --git a/mm/zswap.c b/mm/zswap.c
> index cbaf928f869a..0518441b1eb1 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -1403,8 +1403,7 @@ static struct shrinker *zswap_alloc_shrinker(void)
>   * Scan up to SWAP_CLUSTER_MAX pages on each per-node zswap LRU of @memcg
>   * and write back the reclaimable ones.
>   *
> - * Return: 0 if at least one entry was written back, -EAGAIN if entries
> - * were scanned but none could be written back, or -ENOENT if @memcg has
> + * Return: the number of entries written back, or -ENOENT if @memcg has
>   * writeback disabled, is a zombie cgroup, or has empty zswap LRUs.
>   */
>  static int shrink_memcg(struct mem_cgroup *memcg)
> @@ -1439,7 +1438,7 @@ static int shrink_memcg(struct mem_cgroup *memcg)
>         if (!scanned)
>                 return -ENOENT;
>
> -       return shrunk ? 0 : -EAGAIN;
> +       return shrunk;
>  }
>
>  static void shrink_worker(struct work_struct *w)
> @@ -1522,7 +1521,7 @@ static void shrink_worker(struct work_struct *w)
>                         goto resched;
>                 ++attempts;
>
> -               if (ret && ++failures =3D=3D MAX_RECLAIM_RETRIES)
> +               if (!ret && ++failures =3D=3D MAX_RECLAIM_RETRIES)
>                         break;
>  resched:
>                 cond_resched();
> @@ -1635,12 +1634,17 @@ bool zswap_store(struct folio *folio)
>
>         objcg =3D get_obj_cgroup_from_folio(folio);
>         if (objcg && !obj_cgroup_may_zswap(objcg)) {
> +               int nr_written;
> +
>                 memcg =3D get_mem_cgroup_from_objcg(objcg);
> -               if (shrink_memcg(memcg)) {
> -                       mem_cgroup_put(memcg);
> -                       goto put_objcg;
> -               }
> +               nr_written =3D shrink_memcg(memcg);
>                 mem_cgroup_put(memcg);
> +               /*
> +                * Each page adds an entry. Store the folio only if at le=
ast
> +                * as many were written back, or the number can keep grow=
ing.
> +                */
> +               if (nr_written < 0 || nr_written < nr_pages)
> +                       goto put_objcg;
>         }
>
>         if (zswap_check_limits())
>
> ---
> base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
> change-id: 20261223-zswap-max-recheck-7f41b112336c
>
> Best regards,
> --
> Daejun Park <daejun7.park@samsung.com>
>
>
>

  I'm wondering if synchronous writeback in the store path is the
right thing to do:

  - it adds latency in the reclaim path
  - it cannot guarantee the number of entries being written back which
leads to a lot of rejected stores (LRU inversion)
  - it only makes room for the current store, so usage stays at the
limit and every following store pays again

  In addition, global limit handling is not synchronous: it starts a
worker when the pool is full which writes back until the pool
  reaches 90% usage.

  I tried a solution that triggers an asynchronous worker in
zswap_store() either at global limit thresholds (global-like) or at
90%
  usage down to 75% (early start), here are the results on some
synthetic workload:

  0% THP                     v2     global-like   early start
    stores at limit         226k         695k           562
    rejected stores         100k         695k           562
    time at limit          26.3s           0s            0s
    alloc mean            10.0ms        5.6ms         5.9ms
    reads/s                 2956         3550          3474
    pages bypassing zswap   2.7%          16%            0%
    zswap peak              128M         128M          119M

  30% THP                    v2     global-like   early start
    stores at limit         171k         482k             0
    rejected stores        82.4k         482k             0
    time at limit          20.6s           0s            0s
    alloc mean             7.9ms        4.2ms         4.4ms
    reads/s                 2935         3233          3202
    pages bypassing zswap   4.0%          17%            0%
    zswap peak              129M         129M          117M

  100% THP                   v2     global-like   early start
    stores at limit        30.4k        19.5k           105
    rejected stores        27.2k        19.5k           105
    time at limit           1.1s           0s            0s
    alloc mean             1.5ms        1.6ms         2.1ms
    reads/s                 4124         4007          4056
    pages bypassing zswap    79%          53%            1%
    zswap peak              129M         129M          128M

  Both worker versions have better allocation latency (except with
100% THP) and better or similar throughput, but only the early start
has almost no LRU inversion.

  What do you think?

  Thanks,

  Alex
