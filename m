Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409060;
	b=sQU2HxAMVSJW+wTpI2/rpjA7bzmqSSgPlV1J1CVkTO2dCTSCNVX7fZ4q/nHlf+lpL+Zr
	 GokWlOiXd7mNkkZTfnkYzftHh/04SJ295YinVuc570ZTI2z43/RFN6g/UcHFre17b38jB
	 P8IqkB+Ee/zRzvxW+1rEtkjFNKc1rA69/9OmDcorj3Ml4XoekRF7E8ZCPFKR7dQg9JlLP
	 qMJ3RslzalOvM0i+sxwPyR4UPVyjmQLOjDj4c0IoT1Ch5ifGMobu41t1I7E9ScYCb9YZV
	 jPMVYL/iaU1+DfA2i2shhgXAYBTHEH/qqtfVQTv2x4jG4dNsqVC+bYVQdmnMQBLZHpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gblr6BGfgMVvn7cXn/x+x2ha+8fF2x214CIrSnsHpEc=;
	b=d4U61JpSiHCSWrnqSTv1vxJcE3eL+alx/gbLZQH08saApdmvu9/v3cx/CjrDLtYuQJbU
	 P7E7xaY39UQMWjFkt3FhrTFqijTg4Xagj8s7S/OT4FjBTWACKLQ5BTpDDLKSaA3YKVG02
	 GtpDav40p8DW6CYaEX19l4lRoiF8ecN0RYySNR2yhzl7JrMQdtJytpE76rcOcDD1nP569
	 RUGgx4khGP8xIIc/XcouVU8KMtvvI49wYIVkuRQw/ltVh4ekEp3zawvE90Zwfa46kcEh6
	 sFE6/VrxS14JRpglGeI/4SFVoQmi6RbBxh/A9mzNoEhYL5fjyCZfDurjPJTsRoox8rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RicQt0+o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10EA5606A32C
	for <cgroups@vger.kernel.org>; Fri,  4 Dec 2026 18:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10EA5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RicQt0+o
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo912108f8f.0
        for <cgroups@vger.kernel.org>; Fri, 04 Dec 2026 10:30:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409058; cv=none;
        d=google.com; s=arc-20260327;
        b=sS8n7q/YECubgwGjp+26npZ8NzFIYeejriQb/IFdjh2aZ1ZuM8GOmZ3BRjF9gI8rZP
         NY8Ygswc0/FlZHGNCUFtDOZZoZ3gclIl+IHM4llJPZvyLXX5p2kP4nwtXEt1TCEvaO8W
         TatNgPRVSrqbhdRQSL7W1WZztBQLhQW06LxS+LP8swhaVrxG8NOmUIGP2AN9kApXRqs0
         zOA+FWVNvzbaQxLN+UYC5Mp0z1s5wfXJUHmD6dOxlL65Bjh1yCcPD/d99TIN3gQddB4S
         +dlcJJqaGmZ7buWj3mXCEblosANR/LwqK0pTveBoj0UAb7lJSzfjTA4yRT/kk3Y77KxU
         1Taw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gblr6BGfgMVvn7cXn/x+x2ha+8fF2x214CIrSnsHpEc=;
        fh=3/6/qdwxVqGqqF806bEtaT3boT+RX8q8QUqHxu8fLow=;
        b=QvfengmUr/VX3v7Oc3zkJd/oI44q26pXerRIRbFadQ3wWOQw7XmeZ5ovjIAS+H5uln
         6ssBcxxGU/Cnu5mDJvyS8GwGXptpdaJBkZRoY5PVn8ydLsSSDXAFB02g2ung2pVz54Z1
         N+4lnDreYtkV3EaP+Dl8rho+s3YkPj1kyh+n3Cr3YmyiJR9JB9ebq9+XmbkVQYR2Ccvk
         2R/tGgO4i4PkbFIYGAV6CXskFrIWlWDZjmyotdWH/cFZzBzinP02WAE/pPeCh40y7BN2
         VVPAxZ98TMswM7kd5SjhX5X9hcUEajfBbNfM0z+OkkZMo90afTsZ0N4dvGv+s0xE0NzC
         Ihrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409058; x=1797013858; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gblr6BGfgMVvn7cXn/x+x2ha+8fF2x214CIrSnsHpEc=;
        b=RicQt0+oxrzzNT5pWq04yYzuqpe1r3I68kBlKFaOUMKEXZfYoTwcXDPC/ay7VWv5pf
         DUX0TXFwJY4RcbYFnhG0opI9OmDttYwDWrz55tkGn7PkUa+rKas7Nx9Y6V+jlsxRwLve
         1O7pmJfV/nF80V+mbpZPJOgQkMEH+Uc7LtHbUTHZ4tdf7XdcCNIGaaaQmnrFnwuAIIrS
         D4gp3sTIeuUibBuroczgjC64xemmZ/gWjBaz/3QfRBrHT/xwbDkBB6dFcXlA7ti7mNrV
         UENUPrv1/lReP5WNTVQ3b6Cirz/t4EmFD54qLp4lwB3bYBjhi4kcM2R+HEh2v4sScdYJ
         HPmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409058; x=1797013858;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gblr6BGfgMVvn7cXn/x+x2ha+8fF2x214CIrSnsHpEc=;
        b=vntaea7MJG1j2cn7qZJCvSHRJZbzjvQtnD9GADl96/t4gSfQwGsuPEg4h2M5e65ZEd
         Z6YHnOctGNsGO+Z7iB/NAuemgUCekBx3wq8sF8DPo35yV75QLSdhPtqKP2CcmePb9AI1
         AdcIqwtcE6UojWYLxcK1NmoJF1Vu8uwRF4ISlIYwEZM3CElgFS3OtwUEfWE54EhQYOOn
         AxItGwjhHrziPFBIlM2zH+AslFMwYidUmO/A0xEQRQ4EUo+ZD2iV1ajQrFOM/UuNaVlK
         5th4wdi7JFcCZX8ea9egCuHz+nGBewHnUiUk/5oHmcL5slfKyGE3Ffncxif7H/V8USy/
         TFLw==
X-Forwarded-Encrypted: i=1; AL+hErFvTN8clUkvtrMsuwUqlPOP+KwZS2bFpZ7P+sbjpbsapJOYUP5SgwYGOMrWb8msXtGN142MFSKC@vger.kernel.org
X-Gm-Message-State: AB4q+uHC+X/yHUD2LNb9zLuoxz/o50J8/rbZne9iONR5FUG0DLBzHrMz
	OdAVJePxVopkvMX04DXF1vFmKcsNE5eM6PBdRkAiFw7H8+IQUF2YEibBq2RUuIoABMiwuuyhdC8
	mp/1PwvF6hOUVGeojltXPQ0MVtaYyhnc=
X-Gm-Gg: AZFdTZeHQhttYbJGzHWau2lFcgOH/faLhxH7BZgM8w5YNIoGsHdYoOQx/Cz7pDLCT1B
	dT6GDup/KBNymGieHWiUl+3HCbFyuS/kWczqMSRXhkW+nBFx92HYM1WE4SiT+Z2n4CPXO4BhU5+
	Z/C23fYbs+reBvwOZMYVQg+78l6xVbAnrl2dAEyHmAlQ/f1woDvDjx/Fs/EwuZAUmCi2T+RYshx
	E9JzNil2V6q/wA/zGMyewf3abflwLVDe5bLlSZubmfr9KjSSmhmDZuwCELG09aSe9bZXYVYLLpX
	LII9iGOzijLloulglJzeDTbnqq2pvs2G/Jkm6CjcpMicetfSaXFe8b8QXS3A/vUgOhqtuGwt9hj
	hjbXyYwiEK55cj13nKE+JZZzelpFx+mF4LgKhRXdJaGdJwrQnqtNfWh7JnZJo21LoHwsJJYBKAO
	wEH5LpgOPCwlz7mQbWEBBI7BqRCMdNnaJULYaxEdihtjXuRaa1kqbKbrlqOfLZ4Hu3X+NyhQ==
X-Received: by 2002:a05:6000:2dc5:b0:4a8:f1a5:efbb with SMTP id
 ffacd0b85a97d-4d1ea1d26a3mr6632274f8f.12.1796409058271; Fri, 04 Dec 2026
 10:30:58 -0800 (PST)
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
 <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com>
 <CAKEwX=OTDDASS5oWpLV1NMDDbymrUqnXimOSE23TMotUBBhqLg@mail.gmail.com> <CACePvbVFCmj6X0ya-2VcBTf0x9ifYA4EPd_wAhE5bEy8T+7GTw@mail.gmail.com>
In-Reply-To: <CACePvbVFCmj6X0ya-2VcBTf0x9ifYA4EPd_wAhE5bEy8T+7GTw@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Fri, 4 Dec 2026 11:30:46 -0700
X-Gm-Features: Aa3M54rUmAZJDWMkl3v8Us2QAIxMOb6eehL9pHO6gvVOXrBI4yBsUF0gSisHHhc
Message-ID: <CAKEwX=MsPkczkkU8HsbOOCC-Ntf5k2wea+u51cgdnpGy4vD-uA@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Chris Li <chrisl@kernel.org>
Cc: Kairui Song <ryncsn@gmail.com>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Baoquan He <baoquan.he@linux.dev>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Barry Song <baohua@kernel.org>, 
	YoungJun Park <youngjun.park@lge.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	"Lorenzo Stoakes (Oracle)" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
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

On Tue, Dec 1, 2026 at 10:27=E2=80=AFPM Chris Li <chrisl@kernel.org> wrote:
>
> On Mon, Nov 30, 2026 at 4:26=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wro=
te:
> > Ah I see. It's logical footprint, but enforced on an allocation/used
> > basis rather than mapping (i.e address space reservation, which
> > existing vm.overcommit modes regulate).
> >
> > I think swap sizing is still the wrong interface for this. IMHO, it's
> > a crude emulation, with some downsides:
> >
> > Say the desired logical memory limit is 4GB. We have 2GB of physical
> > memory limit, so we emulate that by setting swap size to 2GB. Now say
> > I have a hot file cache of 1GB, and 3GB of cold anon. That should be
> > allowed, but you'd thrash prematurely or OOM because you can only
>
> I think you and Kairui have different requirement and assumption in mind.
> You seem to want the maximum compression. (Max memory savings).
> Kairui's usage case cares about the consistency serving quality by
> limiting the total amount of swap (a bounded performance penalty
> caused by swap). My read is that, page faults have a much higher
> access latency than RAM. He is trading less memory saving for more
> consistent run time behavior. The compression ratio is determined by
> the workload, which lacks consistency from a job scheduling
> perspective; he does not want a high compression ratio if it causes
> too many page faults in the worst-case scenario, which would impact
> serving performance. It is OK to OOM there, because if you have too
> much swap, your worst-case performance is trashed anyway. In this case
> the solution is to increase RAM not increase the swap limit.
>
> Both requirements can be valid use cases.

Yes, my personal use case is closer to the second one (maximum
compression), but I'm actually describing both use cases here, and I
think static sizing interface seems wrong for both.

For the first use case, gating phys mem and gating swap size
separately is not the same as gating "logical memory footprint". It's
essentially the equivalent of using memory.max and memory.swap.max to
simulate memsw. It's not quite accurate tbh. That's is my point. The
user is only still using 4GB, logically speaking (1GB file and 3GB of
anon). We're violating that guarantee, because we give the host 2GB of
memory and 2G of offload capability, which fails to serve 4GB because
we incorrectly predict the split.

>
> > offload 2GB of anon, and compressed anon + 1GB of uncompressed anon +
> > 1GB of file cache does not fit in that 2GB limit. If we can just
> > compressed a bit more all would be good, but this requires knowing
> > apriori compression ratio to properly set this limit right.
> >
> > It also limits the offloading potential of the system. On a system
>
> Yes, that is the desired behavior for him because you two have
> different constraints.
>
> > that relies on proactive guest-side reclaim to overcommit VMs, we
> > could have offloaded 3GB, but instead had to stop at 2. This adds up.
> >
> > Unironically host-wide memsw is correct semantics here: physical
> > memory usage + anon offloaded ("swap"), but irregardless of split. I
> > think this calls for a new interface. If we're going to design
> > interfaces, why not go for the right one?
>
> I see different usage requirements; there is no right or wrong there.

Ideally we should support both use case. I'm trying to think if there
is a better interface than swap sizing that can work for both.

Anyway, as I've said before - adding interface is easy. Removing
interface (whether because it's the wrong thing to do, or if there's a
better thing to do and that better thing might not be coherent with
the old knob), is way harder. We should be more conservative, and
expose as few knobs as possible in the beginning, then gradually
expose knobs on a careful consideration basis.
