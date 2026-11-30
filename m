Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796042072;
	b=Kac04r3HBCpiWebrO9kDVpATyP0NIX3bFrjY/hcTt/xyT5lEqkrG2LMRu1vGa13jd8O4
	 WHhpnEeNz425bdKGLUObx73YmY546o0jeYbVhM4ukysnb9JnIsc8RivFvBcRENRt4WmEG
	 t8Ne9M+iMJhq2e3W9cEkF7kHGsLNiZp/hnHbTWD+6kpkCyZsxCJAFlQGpP8sYt2tB8/k6
	 ubeIwIg8e/DnBSZgieAiIL1gNkrs6zKM0XHb+Y8rvhq9CIk5SAjbcwwT98D/jXJVzBnT9
	 QR5vPpYuRHnyMUcIiP9K5wpmBBn+RBg0ml+pt3SyRzaqLPHQx1zwTwSfVIRla/0Y/rA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MsOl4LqrqtYbbt1ycjycxOCQitHRWcCqidNTjXehg10=;
	b=hLkeFGOIAjmiscPKvl/2IuAwrk/l3FKsH0ONblIZKSMBWO8f43/XI+m48GMynv1yN/XP
	 7oOJhAxYpeWswSWypJKbH64SQHOknjaTNRoZ1yk4EtNmrsxwNF/f7dG5fiSnckTo/WrvP
	 XCnJquPqw5EImzlcLznNCTFMaoEhEEqc1gd5wyI5iFwXqb1Vo778qvLfiyach0Q74xAA5
	 DB3QlG1vaRhPB8e04HUCc0xOhxK13/0VKnXjzNMoffEJypUI+bepBuvofznip714TQkTF
	 ihZQL8RNdSu9BvrL1ylyo0Y9Ze3XOWMX49dtG3zjncROqlYBw3RK8gzbVoxR8m7vuCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CPCiVpKO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E4B606A32E
	for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 12:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E4B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CPCiVpKO
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so86576335e9.1
        for <cgroups@vger.kernel.org>; Mon, 30 Nov 2026 04:34:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796042071; cv=none;
        d=google.com; s=arc-20260327;
        b=pSPvgslLLz4TB4MjqJd7QQlLmxxsQchl5fpqiEQED9w0m/MPzON5e3iDCBpClpUVR2
         j3JjjMvsrs9OEF/ygsr/6DE18/T15KwdINHh48xyr+kD/uhLugfKmc+SfBNIHR97uRAN
         1y423c/HpIAtJwniKpsGxE0D7fJ0d2SSTJ4UsMO7RyWcQsGAO4XjO9j4vPOvQJx/2PZ/
         nLKWqRGU4PYSkFvchxgOF8fv/MEYO7Ee/uT7C3RZ9iiwx/xIXUr4hd/7tWLm5adzGoxN
         ef5OnGdS0hAcwXwXbcDX6jzWErDL+4c72myJdoIYS4d8TCk4E+5RNRCfFFLbQm8YOk5e
         Bp0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MsOl4LqrqtYbbt1ycjycxOCQitHRWcCqidNTjXehg10=;
        fh=sFWGKB2ra395Lr/+ECHLz5zBcHrqB/9UowVaipcQPok=;
        b=dpdY+WeU8o64nXw/455jN+sbmTPHZ/l9f9sZEiFQet4lLnsKVztGvwaWaG/uZVc68Z
         gDUux3t/GptdTeCCLKESc0KAiS8DIUCwplLIA20A//nfkuHcrS877OsDx+Mhcbnymho7
         B1cKYOlIhD2XC+JYeHI1/yVzzg46mmvJl/372yirkgxIG476EgUJfe/tZdoYaP+CZSNU
         k5chw9PQ87T6bPpSFcuAj/0K58ku12sr9Doi9IJ/DmAkLWWm+c6cULYKs38PX8r1ycvm
         Vk1R9bnh5XMyNiak7ZvI15LsTmst13wDZxDk34w+mhC/izTzmTZXpZDzJo+0lVjoIhhm
         cisA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796042071; x=1796646871; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MsOl4LqrqtYbbt1ycjycxOCQitHRWcCqidNTjXehg10=;
        b=CPCiVpKOTYV9W/YOepRFDWAMV//w8JBovYryUpl9X/b9ZlYl1i5mZll/7LzM7BFL/l
         u58UHGZaf5cVq54sYn+CesFo3IBPFgSrGg24Rwee5cqa3M+yVsvT2pNRHpndQmB4WNM1
         S5QGrkRvA0tnaO5axKUoisSiCz5a0IXJ+wBmjSySUdk3LOE0RFfzd8AEKK/9SedGacbE
         HDzrg4fBHpx4m+HM3lED8s6pvO9ZahQ8tCQ/p5FWbPp2SF37OI/2N++AXSwpUiJRS1w6
         17iB6ekmcvVU6j76KqGFfFy48X0RA9TrK8WyEnepEN4vhec0p+sV4TF4RP9YvvX4b7Yn
         uVJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042071; x=1796646871;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MsOl4LqrqtYbbt1ycjycxOCQitHRWcCqidNTjXehg10=;
        b=QSgiMFLHT3L6a7HVkBseml0kgpUaHhbbo/SuN7B6EEFEcxpJqCli1EDdY3P/KwTB4X
         C2SLKOLWl0er0N5UNsgS2dDUWlmZsYwjM6E7es/+TCaS3m/V1Y6GCYS2eIfs+I4h+79Y
         vl3xbndL/dgM4t9+q8i2lOiY7cmDuCN0A/t7n8DuvQXeUcCvpLlEtQZCR62W93qo1+8y
         YduOmExsA13UxQuTSmMMfxFplQoDCULi8O/+aVVjtCsF4FBYWaHVS3PCFhJmKKzx6Bc1
         L4krSaxlc57GzqwzlQOuyH1EOBYxn93uI0jR+w+YP1l1/svTv2lgVurvlnzZk9+E4pO7
         jRng==
X-Forwarded-Encrypted: i=1; AL+hErEGvzHHVhkQcjamRNKgkNhs+XmroAywq1sHve1+UL4ToxZ01I0BeLYaleyXHD5YdGyLxYBvGwAM@vger.kernel.org
X-Gm-Message-State: APuU4Z+cXb2OdSJ6unPwAvzhnrok0DBpQR5Kmjbcr6f/Lq3cq2xO358u
	zHXLTFSq65civVY8EXMLfqwCg2y15nf8C1rx5rfQJ1ZFshbo+wZn8Dy5IVtxNPdcBNqXuTeOq8K
	WzSsV0PhvwB84osvc5IaRgblkoq7TGfo=
X-Gm-Gg: AZFdTZczNWD9Y57TF51HZm71BeMeKDKFH6I18yf+XFtil3via8Z/OqTRMUZiY/GG0I0
	tnyx677/rdwgqt4fM/gNXHlJbU8W4EuCew+oUg5P1QL+bqHLZF+a30o5Az3Mj02/i/Yag34jNxu
	/ZO3H8ZK8rezOfNsUcFJNRvaaRoKbkNJSUfJBqhuw1O2JCQdSG+tOuKpAP5WGMOiA+f0KS2fX5H
	eCYISDwTRpBhcXvgnqGlCypnxG16tIJmqEiphcOlLBEpN0/f8Hqj0UGggPk79sTgljUTqturVbu
	xQRqc4sAJFRWm2a0DIMi7B2jwtdub3sTUvNDOUv64df4B/UUrs+MAT9ppYNhPJSFFEAx69JbG+y
	dx4SS9YwnoN/KXdy3IwJKu9VPncoypOwplgfaExChuuBJwFLmxran98B4HJY3/TNaQ5F0QeKXQv
	g1cRA3kReNCCy54ICpaEHk1YHkksxIsCHGoeXfXb98Dt4J9MjnNc5iyCP9ITR1Zh0Js6zrB/a/3
	0I=
X-Received: by 2002:a05:600c:64c6:b0:4bb:6a75:d04f with SMTP id
 5b1f17b1804b1-4bb88807d96mr638718205e9.8.1796042070524; Mon, 30 Nov 2026
 04:34:30 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
 <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com> <CAKEwX=OTDDASS5oWpLV1NMDDbymrUqnXimOSE23TMotUBBhqLg@mail.gmail.com>
In-Reply-To: <CAKEwX=OTDDASS5oWpLV1NMDDbymrUqnXimOSE23TMotUBBhqLg@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Mon, 30 Nov 2026 05:34:18 -0700
X-Gm-Features: Aa3M54pOHMEaPFNi87v3n-LiMcjQpIuVhpYY_iveN19JBgbfKo2MvBtAr8fQgrw
Message-ID: <CAKEwX=MzMm2sh=PQO29vA-jCE07TPA8-Gv57L4=T5zAykoG45w@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Kairui Song <ryncsn@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Barry Song <baohua@kernel.org>, YoungJun Park <youngjun.park@lge.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, "Lorenzo Stoakes (Oracle)" <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	=?UTF-8?Q?Suren_Baghdasaryan=EF=BF=BC?= <surenb@google.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Gregory Price <gourry@gourry.net>, 
	Wenchao Hao <haowenchao22@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Kunwu Chan <kunwu.chan@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, Linux Memory Management List <linux-mm@kvack.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rik van Riel <riel@surriel.com>, Wei Xu <weixugc@google.com>, 
	Yosry Ahmed <yosry@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:26=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wrote=
:
>
> I think swap sizing is still the wrong interface for this. IMHO, it's
> a crude emulation, with some downsides:

I read that again, and it seems like I'm using limit a bit too
liberally. Let me clarify a bit:

>
> Say the desired logical memory limit is 4GB. We have 2GB of physical
> memory limit, so we emulate that by setting swap size to 2GB. Now say
> I have a hot file cache of 1GB, and 3GB of cold anon. That should be
> allowed, but you'd thrash prematurely or OOM because you can only
> offload 2GB of anon, and compressed anon + 1GB of uncompressed anon +
> 1GB of file cache does not fit in that 2GB limit. If we can just

limit here being physical memory capacity of the VM.

> compressed a bit more all would be good, but this requires knowing
> apriori compression ratio to properly set this limit right.

limit here being the swapfile size.
