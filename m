Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797017533;
	b=jUT50o4a40TRuCQlDpGrlIA2ifKC+J7uVPLx82iJUVg5u7OGXe6mkw7nQtaH3rC2m/DF
	 XtOAWA/fRt7Q3fVSyWwLwAxl+C3KYjonBVAgJCQbEMuj+j5xRBC3aYt+aSMI2b4so1ApW
	 NdSu96UhY2N4YRIpQATrUgl3jVn0WwJZaf1EV4NdKHlaI3quS+semy7RZ40avTCJkuthD
	 a1zNcXZP3veHebv1AM+5ZzFFA311i/rqhVX35Aw+wqvajdDebi+9tqvYiKeODhsdUnrll
	 Qw3k+quVaQtx7ocMI8stseBi53VpJNemc6IWJBXoe5+1lLZY7tDmOANyLFtPBI4B0Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8b6LGTKYMQ/U5SHgBA8XMQ2NvuBwRrSDIavpomSUGZU=;
	b=yWWPmETLsHN/YCsueTjFQCnTZMjWtHtt9+H+T5gvv8OeeYgMckw++7rkueZhTKAcovXW
	 tAaLnBDHruUFWnHDfTTlYK7yoaOUms1/N4tQrD8p2Y1Zv4cwCx2WO5jXn9HO1rEDxXyYL
	 Ow7HT0W6t7FgAXateG0WETWHR5Ykqnwg/ocdb7NyeS8WPeTYb0FPMmI+KV/Mwd3Rvr7Sz
	 Po6SM7cSkYDlZGMKBrRarKqUWZVHxbojnmJ0543pf2A7KAZwEUHZ+IjbMTJXEv8ABEq48
	 KcFieV4wbAtL5oMgwjkz0/CtrUlUrHo+dReo9+Vp4yT9X8S5HiCS9vIGCTi0TXODVnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GwxXcDIo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DDDF606A325
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 19:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DDDF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GwxXcDIo
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc20334795so12484365e9.3
        for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 11:32:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797017531; cv=none;
        d=google.com; s=arc-20260327;
        b=Y1AGq/VG8RzfncTZdcq+WjQ35dns33ScrfA4dLaK6nV76Ra2k5FXni5zGhYegHmasE
         F+g9XHPP0xTsej0wcP0JsRxlwNZaflswFJNDJn1hjYRB59X7ppqUVODYnDN5rRfseaXp
         Dj2kHGVq5YJ4QcdrmquSJ5WKJx1gtfeGfI/OhYgRea+vNtJ3C/h2xim2D4+mvF/6K52H
         mtA+5LFr0eUaPwUZXGb6cJ2vaa+i4Sxox8g+O6tPUmhxcrabCDc0Oxel6A7HVlMUX4z1
         oeFguWeJp6tjZiT6W2hiy33Yn1tvNH1rR4dKSmyNb7s16gfjU9ln+IvwmqLAyNsiAkr5
         b+lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8b6LGTKYMQ/U5SHgBA8XMQ2NvuBwRrSDIavpomSUGZU=;
        fh=s44Z9n+W0iOMWKYCe6EPEKaqWwSvQwXcL9DpIaoweEY=;
        b=Ne/6hWK+1vJ0Sy0c9GE+qE0npPgGl2Y1G3hxeOzgF2kiuI4mRCjM75CiVJ+qiEktqN
         L1wSXreyP4ugav/KT5Kk1KrV+Xz3EPVOBsLajx4fi10AxTtZKaavLVRRr7aTH9jyxut1
         9XQFmYp3VLH7FgRmfODAns6mvcgSu8LDXoihz4521N+uqGC0japxU9LSZ9ebe4GcOItG
         VjjCTKE8PrD05bZ2moQI4mEK1Vyw1YzEfSZOC3qpI1XAn7xnUgZ0MCOcIH5f4KpKx+Me
         dLtpp1/2bv+s/WhuBswXA3eVfG6cN3rzn4ycfr+LrIbSCtwEqF/q9yN6CjDb97HDNoSz
         lNvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797017531; x=1797622331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8b6LGTKYMQ/U5SHgBA8XMQ2NvuBwRrSDIavpomSUGZU=;
        b=GwxXcDIoAywTkG0vF0mM4rFvEWFxVxf2PkKQkb1XLOgHX/vRqAWA3QD3GLsz5QXEeR
         j0+HMsRrHYCduIgHkuGDYuqiJ4Ew0vHymnf/eKxn959W+C9ysXIt+gtQ+PquaBhBFKvc
         QMizfjpTXaUCtLw2rYyGc2ubB9XnsZ1+thI8AgwtodHUMo+GqbL+1RHu2bAPM5hm3NzC
         0KBj9BNnUiEguxKITf/2OuV+xGFvAUsii5FOpSZvGqj38P2pVEkKN5Rz50yJMCs8WVRb
         nC7jvMxv125qTZL9iPQBqqIiWPL3K61S3t/I8CQUiP4BfDrNKyoRjmRNnQxLv1dS+NG8
         BItg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017531; x=1797622331;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8b6LGTKYMQ/U5SHgBA8XMQ2NvuBwRrSDIavpomSUGZU=;
        b=MJHBZFIIxwQ2OkKLTst/UNUXeXxdUOpW7mzsvEVsu3nRorDx+VUZdLWIWxKL8EqcwC
         5TGOWF88bEMNza2hGQTDJG/+yjq68pGHish1uXXxoju22r5Ssp6pVxeX5UIIIZqrqbGM
         5xGAPXNJfKEkcl0ftAiIOtBIqa/S6zZBJVEkiq/U/wwReNHWY/dX5EQ+hKcyYs3HmnjX
         Sq1dGsX9/PO/j3OIBQ0yypU77sj9fQlesJb5MNxF1hHcVoho4grbzmEGFO6SewOnYNOj
         blvcmoCYsQU07fV3VzZp2Pg+IK1y11GRXhkWXZDjMi2DwGrGo1aAGqrG/33rQhHuOsAi
         HIKQ==
X-Forwarded-Encrypted: i=1; AL+hErF83r2H2b8xPUNQLeady5urq9V2DT1AyubetKzlNt8iSdNRMfBmr5lGQ+y3a+hQcCcQRrVXIvQ7@vger.kernel.org
X-Gm-Message-State: APuU4Z80HAFcMCD/a3TIyUwSowkai5pa3RF1Wx6AneKUWFJg4Knvodc7
	ufoMi1s5kzbleJj79LgbrJIp2uZm8+7QpmsXt6hF1auLUHo1Aygg3wg16oArypTpySLInf4MFAG
	k4OEPTBSNwwaum/rP2IjbZ+ssPGXTMJfG7SQ4Kk+X
X-Gm-Gg: AZFdTZe6MAa1vsrAGVQBA4iF+v4wfYGxzCf9DhOdKB1QS5yjQhFZTC84Mq1DnPVGTGA
	Y7wr0uUrDZ8EK7aZgzzoZQ4mxp8roF0+xT83G09WOjPfJF0oZvCyq4ARqryRplqfq1zSjw+TsD4
	Tmz2RD62dPmhHxCaXMpdVXl7g87tZsMdhjZ0Kew1pnmuFKV2BXEvY/jknLxTmnO/DLWfwap75nS
	LvSGE+xrwAe9PNfc2zCL2apiAIihfmt9Vek/Z41jFsh7k1Lqh4j47HwT4ckA04IxX6I/sEoXV09
	kqwz4pgPoNGAoN7bQPCxGBCFrJ/3V7yhfoMxUCyn2f8ZsU79wpLSeZATrk2bO3N9YMvYvY6+PEq
	pcwNS1pV2Vjrgvlp0EkrKFvJNiwsH+gMfqHDj3EacbU0nFIZOIO9NyzI9bm4k
X-Received: by 2002:a05:600c:354b:b0:4a3:5991:718 with SMTP id
 5b1f17b1804b1-4bc27a58b87mr72772195e9.16.1797017530808; Fri, 11 Dec 2026
 11:32:10 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com> <DNGS5BHFVOCI.3MUJ9QDFC4NVE@gmail.com>
In-Reply-To: <DNGS5BHFVOCI.3MUJ9QDFC4NVE@gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Fri, 11 Dec 2026 11:31:59 -0800
X-Gm-Features: Aa3M54p1zDqRTr534MfEYEn883S-Zm97bsTLbBN0hshKB80KbTDQkP2cz2zipTs
Message-ID: <CANgfPd85VR3FzhhVPk37C0bo7LKysLOCNMU4sO6DHBBzisGKNg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v5 00/13] mm: BPF OOM
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, chris@chrisdown.name
Cc: Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Tejun Heo <tj@kernel.org>, 
	JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 8:49=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 10:32 AM Ben Gardon <bgardon@google.com> wrote:
> > To make BPF OOM immediately usable without requiring clang or kernel
> > sources on target machines, patches 8-12 provide a built-in
> > systemd-oomd style policy compiled as an lskel. It is disabled and
> > unloaded by default, can be enabled at boot via
> > bpf_preload_oomd.enabled=3D1 or at runtime via
> > /sys/module/bpf_preload_oomd/parameters/enabled, and can always be
> > overridden by user-loaded bpf_oom_ops policies.
>
> Thanks. It's getting there,
> but it's not quite out-of-the-box experience I was talking about.

Thanks, I suppose I was responding to your request without entirely
understanding how you envisioned this being used, or being personally
familiar with systemd oomd beyond Roman's re-implementation.
In response to your question and Chris's helpful comments on patch 9,
I actually went and read the docs.
Questions below so I can get this right in the next version of this series.

>
> To protect one service from the OOM killer the admin has to:

Is ManagedOOMPreference the primary usecase you care about? I ask
because I want to understand how you envision this being used, given
that the policy in this series is invoked reactively in response to a
kernel OOM versus in response to PSI or some other system. (Though
such triggers could certainly be added in a subsequent series.)

Chris commented on differences in how reclaim history is handled, but
I have no way of knowing whether that's a consideration anyone is
interested in for this policy trigger.

I'm somewhat inclined to only handle the ManagedOOMPreference
initially, and add the pgscan_delta stuff in a later commit running
proactively off PSI hooks or a timer. WDYT?

I'm nervous to take on the potential maintenance / compatibility
overhead of claiming parity with or, similarity to, systemd oomd.  Is
that valuable or would calling this just managed_oom_preference_policy
be adequate initially?

>
>   1. build with BPF_PRELOAD=3Dy and BPF_PRELOAD_OOMD=3Dy
>   2. echo 1 > /sys/module/bpf_preload_oomd/parameters/enabled
>   3. mount one more bpffs. populate_bpffs() pins the maps at mount time
>      only, and /sys/fs/bpf is mounted before step 2.
>   4. find the id of the cgroup and write it into oomd_policies
>   5. do step 4 again after a restart of the service.
>      The new cgroup has a new id.
>
> quite cumbersome.
>
> Steps 2-5 can go away.
>
> For example
>
> iirc systemd keeps ManagedOOMPreference=3D in the user.oomd_omit and
> user.oomd_avoid xattrs of the cgroup, so bpf_cgroup_read_xattr()
> can read them and do its thing.
>
> The unit files that people have today will start to work.

Oh that would be very convenient. I can certainly do that.

>
> Here is what to aim for:
>
>   the user wants to         the user does
>   ------------------------  ------------------------------------------
>   see the policy            bpftool link
>   turn it off               BPF_LINK_DETACH, or the boot param
>   load a different policy   BPF_LINK_UPDATE to another bpf_oom_ops map
>
> Whether to default bpf-oom on/off at boot time is arguable,
> but if people selected BPF_PRELOAD_OOMD=3Dy, I think default=3Don is expe=
cted
> and bpf_preload_oomd.enabled=3D0 will turn it off.

That makes sense and is very concrete. Thank you.

>
> Also pls rebase
>
> diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
> index e4e680d..ecb5698 100644
> --- a/kernel/bpf/cgroup.c
> +++ b/kernel/bpf/cgroup.c
> @@ -3265,7 +3265,11 @@ int cgroup_bpf_struct_ops_attach(struct bpf_map *m=
ap, const union bpf_attr *attr
>                 return err;
>         }
>
> -       cgrp =3D cgroup_get_from_fd(attr->link_create.target_fd);
> +       /* No target_fd: the root of the cgroup namespace of the caller *=
/
> +       if (attr->link_create.target_fd)
> +               cgrp =3D cgroup_get_from_fd(attr->link_create.target_fd);
> +       else
> +               cgrp =3D cgroup_get_from_path("/");
>         if (IS_ERR(cgrp)) {
>                 err =3D PTR_ERR(cgrp);
>                 goto cleanup;
> diff --git a/kernel/bpf/preload/Kconfig b/kernel/bpf/preload/Kconfig
> index aef7b0b..f7b4fe5 100644
> --- a/kernel/bpf/preload/Kconfig
> +++ b/kernel/bpf/preload/Kconfig
> @@ -18,4 +18,11 @@ config BPF_PRELOAD_UMD
>         help
>           This builds bpf_preload kernel module with embedded BPF program=
s for
>           introspection in bpffs.
> +
> +config BPF_PRELOAD_OOMD
> +       bool "Built-in systemd-oomd style BPF OOM policy"
> +       depends on CGROUP_BPF && MEMCG && BPF_JIT && BPF_LSM && DEBUG_INF=
O_BTF
> +       help
> +         Attach a systemd-oomd style BPF OOM policy to the root cgroup a=
t boot.
> +         bpf_preload_oomd.enabled=3D0 on the kernel command line turns i=
t off.
>  endif
>
> diff --git a/kernel/bpf/preload/bpf_preload_oomd.c b/kernel/bpf/preload/b=
pf_preload_oomd.c
> new file mode 100644
> index 0000000..ab78684
> --- /dev/null
> +++ b/kernel/bpf/preload/bpf_preload_oomd.c
> @@ -0,0 +1,46 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
> +#include <linux/init.h>
> +#include <linux/module.h>
> +#if __BYTE_ORDER__ =3D=3D __ORDER_LITTLE_ENDIAN__
> +#include "oom/reactive-systemd-oomd/oomd.lskel-little-endian.h"
> +#else
> +#include "oom/reactive-systemd-oomd/oomd.lskel-big-endian.h"
> +#endif
> +
> +static bool enabled =3D true;
> +module_param(enabled, bool, 0444);
> +
> +static int __init load(void)
> +{
> +       struct oomd_bpf *skel;
> +       int err;
> +
> +       if (!enabled)
> +               return 0;
> +
> +       skel =3D oomd_bpf__open_and_load();
> +       if (!skel) {
> +               err =3D -ENOMEM;
> +               goto out;
> +       }
> +       /* bpftool generates it with target_fd =3D=3D 0 */
> +       err =3D oomd_bpf__attach(skel);
> +       if (err)
> +               goto out;
> +       /*
> +        * This reference keeps the policy attached. The link has an ID. =
The user
> +        * sees it, detaches it or updates it to another bpf_oom_ops map.
> +        */
> +       err =3D PTR_ERR_OR_ZERO(bpf_link_get_from_fd(skel->links.bpf_oomd=
_ops_fd));
> +       /* The fd can be 0 this early and skel_closenz() skips 0, see bpf=
_preload_kern.c */
> +       close_fd(skel->links.bpf_oomd_ops_fd);
> +       skel->links.bpf_oomd_ops_fd =3D 0;
> +out:
> +       oomd_bpf__destroy(skel);
> +       if (err)
> +               pr_warn("failed to attach the OOM policy: %d\n", err);
> +       enabled =3D !err;
> +       return err;
> +}
> +late_initcall_sync(load);
>
> pw-bot: cr
