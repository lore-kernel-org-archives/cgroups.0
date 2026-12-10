Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878163;
	b=3goxqus8fJGjf41m3/GsPKyPP9xY3p630BjsgWXanF456b8Gdi3ewDAUzbdfkYK93ZQG
	 cbyZ/NJrstmrs+FYMZSGO/pVSLZbDs+2cMTFfQxV/vILZeU5qpLuP5PKW7Zqz98EKB52/
	 +0rhMvJ1Zt9XMElW7gcCGpBTzRmRy5dkqhVl7bDRvlq93s2qf2kIImr0AeBXREQ5Q958T
	 yolOCkzQ67ozfOMU2zWAZEs1NXTqGC5/WGNeJGLIjAG5n5359YwpsAfiLrLQn3Kx2dil2
	 Regmh3GinbV7BzWkX88o12yFevQ1LtM9Lg49e7jqfQQa9u1/BQNSlRbJIX5EMcT7Y+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=VbOq3aq8ncxfd/JElw9S3S/JdXVJVJYfwU5U9Abz8xI=;
	b=dI1eYXGb9Uob4ViSBmJkjEE2fH6jK8UUfPUQCEzWLswF6XsHaX8EbIdFsjz8FqbmeBXb
	 THQvNQQr1+/E3bmAwiMbNhx/OJ1I5TpZLZnNqcsBWkCvjbOh9LQcJfKpl7AnHc9xUAbb0
	 pKe3RENPHP/VELaT3wod6Jo7gQ2eYKan6Dw41GpAAc6FB7nEPSr5pXSARYpAs0gMUXb3T
	 IyC6m6kXjpbxvuFurvFrhTgwoGvQj5adfpAOnaIwpP49gdsPB2B0C5OKe8U2iDmkoa3mx
	 mh9h30j1ZGq/cfPcfY5S6HmYPxUPeoY1AO3sYSuPRkDRDLddBnpAlkQnmICA12o7kow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lu7E+Mq6;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBDA606A323
	for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 04:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BBDA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lu7E+Mq6
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0621eec70so15116735ad.2
        for <cgroups@vger.kernel.org>; Wed, 09 Dec 2026 20:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796878163; x=1797482963; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VbOq3aq8ncxfd/JElw9S3S/JdXVJVJYfwU5U9Abz8xI=;
        b=lu7E+Mq6iqEVE/tdQHCx7MuyT5xrQBqdGki5je0ADiFdLTjQe+iaUG6Ph1/s4prDs5
         5x02pSLWVX2J1V3Cgm++wXLS5CkPw9UXHk+kv9gge+KGNgpJ40KpyKdsXAF1AdIWOzEJ
         JmFRjenpgaXjVSRPJX079Dxa2Yq62M84t2TlJBb52ZL9wRZjQvuNCAQ3x87QTGVp+EMV
         GW490n8VjEtb+yU95FIq/uR9GFeRQ7ulKqqVXcJONB9MDVT5qJIH+3P4J3DlCWeUPDmT
         04jO2fS3QOJ9+Id4GTdjqIWhMOP5T07DeN1jo6lFA+zvdkIz0CEpcrZX2XFel/+sfIAG
         cFVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878163; x=1797482963;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VbOq3aq8ncxfd/JElw9S3S/JdXVJVJYfwU5U9Abz8xI=;
        b=WaEnrfAcbqH+FUf6sP9Yk3cQipT8tp279WVAxmpfx2jPiK1FqIgDsYDerGJ2t4ZTt/
         Dw2qIJH9lhCYjfNnYte5xjRbOeD2k9QWHcruhyO6CNcBR6aFl8lCsRtU6aK1MjNzSgNh
         mKIbwv/b3gFd3pj5ugOQxH4WlGBpgmsaD/egYa5PkxgQ5v5SsLotIbXAFRJvmxCiR33z
         HRwJFGnSh02rFCKJ4LKIF1nksr3CgY/LXrqMuR7EA+940+DLzF6o9IQisJ1NvDMMEUlA
         gJAG40ExAG//zKT5ixqbiWmLDUMY8vNBreF0Sntl48yk58qlfMnY/Za3RpjG8cqF399d
         +3Vg==
X-Forwarded-Encrypted: i=1; AL+hErFfJlYxPKOpRcwVqiXm1EWRVWfJpMiGmHEvywyKw8UDUSa/uUThX0t91LzeQADMaaHLkF7I/9U+@vger.kernel.org
X-Gm-Message-State: AB4q+uGZuYPPolIeUDi2mg8KOliX5vUNclBA9wAVr1lzveb5EKHlyfr5
	G7+Or5jUfmBzRblfsf3wqaLG5/NphrPeveDUhOFDsJUDsfO0ojAjfC3H
X-Gm-Gg: AZFdTZd1laZZ6ImGoIl/rEDJwsnj7MgcrFoSJv3lMFZogHzmYcAPDSWLYajQaLwBlU+
	m5bKYonNfpTzDz8Cv54oZKjm1gVWh2UShfrrIKDw0lAP1HQDXNkJ+4GMA0ATF/EyJC2MYwIoJaP
	uLyPpTRCezgROA4bs/VgjgxhhN2yXB9ri8dfVaQIiT6NUjKrRDfpbqeTwCkw/7XuRYJqszgNHZ9
	tofRwwSc+3rKkzGO6sGctBYEh+p+MyosfPXOHQBojJuBBgaGfWIeL4ooDFcfHmEvQKVA3JxGXtr
	04p8RSg8+GNP4THf64NiN4CnDWum4N9DIVnnfu6cJHVIQXfQZTo/YUFFrLmG7c3twLPtawthsJN
	ISs0VuS1aorIO2y8eb8rDABOG+weBxhR5FHtGjzUx2OeqqonZd78RGiW0adDRJV04TzGj3ospGf
	SLXib1vQo6/hb9v492vM5AQHMcF62wSCYU9pUk4o3eg5S9As9t957RpOABwxX21xHllcy+3MjdF
	/bBeigU4J/ZkOrh66LivZtKgl0XbyOfEDIhQD3oXEJxOcjKxQ5+K9AOAlnbbNmm4KpzedsdPkai
	4Py5/fneGwi3sawYKIT+bHLY9iEEbgIQGuFps9gO2pjG9CuELgP5AWFq7Zqul1h54BoVTudZ7g8
	nm5BUM84utpHwUiFRmgNCLvFUa1A5ZIi22A==
X-Received: by 2002:a17:902:c405:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f42c53fb80mr50789435ad.28.1796878162476;
        Wed, 09 Dec 2026 20:49:22 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f7c65sm30221105ad.67.2026.12.09.20.49.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 20:49:22 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 04:49:21 +0000
Message-Id: <DNGS5BHFVOCI.3MUJ9QDFC4NVE@gmail.com>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou"
 <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>, "Lian
 Wang" <lianux.mm@gmail.com>, <benbwgardon@gmail.com>,
 <bpf@vger.kernel.org>, <linux-mm@kvack.org>, <cgroups@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v5 00/13] mm: BPF OOM
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ben Gardon" <bgardon@google.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner"
 <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Roman Gushchin" <roman.gushchin@linux.dev>,
 "Tejun Heo" <tj@kernel.org>
In-Reply-To: <20261209183232.2129429-1-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 10:32 AM Ben Gardon <bgardon@google.com> wrote:
> To make BPF OOM immediately usable without requiring clang or kernel
> sources on target machines, patches 8-12 provide a built-in
> systemd-oomd style policy compiled as an lskel. It is disabled and
> unloaded by default, can be enabled at boot via
> bpf_preload_oomd.enabled=1 or at runtime via
> /sys/module/bpf_preload_oomd/parameters/enabled, and can always be
> overridden by user-loaded bpf_oom_ops policies.

Thanks. It's getting there,
but it's not quite out-of-the-box experience I was talking about.

To protect one service from the OOM killer the admin has to:

  1. build with BPF_PRELOAD=y and BPF_PRELOAD_OOMD=y
  2. echo 1 > /sys/module/bpf_preload_oomd/parameters/enabled
  3. mount one more bpffs. populate_bpffs() pins the maps at mount time
     only, and /sys/fs/bpf is mounted before step 2.
  4. find the id of the cgroup and write it into oomd_policies
  5. do step 4 again after a restart of the service.
     The new cgroup has a new id.

quite cumbersome.

Steps 2-5 can go away.

For example

iirc systemd keeps ManagedOOMPreference= in the user.oomd_omit and
user.oomd_avoid xattrs of the cgroup, so bpf_cgroup_read_xattr()
can read them and do its thing.

The unit files that people have today will start to work.

Here is what to aim for:

  the user wants to         the user does
  ------------------------  ------------------------------------------
  see the policy            bpftool link
  turn it off               BPF_LINK_DETACH, or the boot param
  load a different policy   BPF_LINK_UPDATE to another bpf_oom_ops map

Whether to default bpf-oom on/off at boot time is arguable,
but if people selected BPF_PRELOAD_OOMD=y, I think default=on is expected
and bpf_preload_oomd.enabled=0 will turn it off.

Also pls rebase

diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
index e4e680d..ecb5698 100644
--- a/kernel/bpf/cgroup.c
+++ b/kernel/bpf/cgroup.c
@@ -3265,7 +3265,11 @@ int cgroup_bpf_struct_ops_attach(struct bpf_map *map, const union bpf_attr *attr
 		return err;
 	}

-	cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
+	/* No target_fd: the root of the cgroup namespace of the caller */
+	if (attr->link_create.target_fd)
+		cgrp = cgroup_get_from_fd(attr->link_create.target_fd);
+	else
+		cgrp = cgroup_get_from_path("/");
 	if (IS_ERR(cgrp)) {
 		err = PTR_ERR(cgrp);
 		goto cleanup;
diff --git a/kernel/bpf/preload/Kconfig b/kernel/bpf/preload/Kconfig
index aef7b0b..f7b4fe5 100644
--- a/kernel/bpf/preload/Kconfig
+++ b/kernel/bpf/preload/Kconfig
@@ -18,4 +18,11 @@ config BPF_PRELOAD_UMD
 	help
 	  This builds bpf_preload kernel module with embedded BPF programs for
 	  introspection in bpffs.
+
+config BPF_PRELOAD_OOMD
+	bool "Built-in systemd-oomd style BPF OOM policy"
+	depends on CGROUP_BPF && MEMCG && BPF_JIT && BPF_LSM && DEBUG_INFO_BTF
+	help
+	  Attach a systemd-oomd style BPF OOM policy to the root cgroup at boot.
+	  bpf_preload_oomd.enabled=0 on the kernel command line turns it off.
 endif

diff --git a/kernel/bpf/preload/bpf_preload_oomd.c b/kernel/bpf/preload/bpf_preload_oomd.c
new file mode 100644
index 0000000..ab78684
--- /dev/null
+++ b/kernel/bpf/preload/bpf_preload_oomd.c
@@ -0,0 +1,46 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+#include <linux/init.h>
+#include <linux/module.h>
+#if __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
+#include "oom/reactive-systemd-oomd/oomd.lskel-little-endian.h"
+#else
+#include "oom/reactive-systemd-oomd/oomd.lskel-big-endian.h"
+#endif
+
+static bool enabled = true;
+module_param(enabled, bool, 0444);
+
+static int __init load(void)
+{
+	struct oomd_bpf *skel;
+	int err;
+
+	if (!enabled)
+		return 0;
+
+	skel = oomd_bpf__open_and_load();
+	if (!skel) {
+		err = -ENOMEM;
+		goto out;
+	}
+	/* bpftool generates it with target_fd == 0 */
+	err = oomd_bpf__attach(skel);
+	if (err)
+		goto out;
+	/*
+	 * This reference keeps the policy attached. The link has an ID. The user
+	 * sees it, detaches it or updates it to another bpf_oom_ops map.
+	 */
+	err = PTR_ERR_OR_ZERO(bpf_link_get_from_fd(skel->links.bpf_oomd_ops_fd));
+	/* The fd can be 0 this early and skel_closenz() skips 0, see bpf_preload_kern.c */
+	close_fd(skel->links.bpf_oomd_ops_fd);
+	skel->links.bpf_oomd_ops_fd = 0;
+out:
+	oomd_bpf__destroy(skel);
+	if (err)
+		pr_warn("failed to attach the OOM policy: %d\n", err);
+	enabled = !err;
+	return err;
+}
+late_initcall_sync(load);

pw-bot: cr
