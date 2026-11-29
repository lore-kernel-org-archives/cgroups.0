Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795930713;
	b=bQ/r+BYEZTTymhJVwS2B1SxXA0OFHkLn7BUomhMTuHz1JwMhMz81aaKWO1TyCiFeQBsG
	 jX53nIJXvJfArqYV9aB4sth+gCKgucGQThR612GRb4COn5e+hudUPtmSXi96AoSxZH8aJ
	 nkJcIZaZEB+AHItBsRFkqHW2gqP8kA4iHMS0ajsSb+36RI+F3L8agFU/oZwjMlbhPFQQW
	 QTpyF4ay1K4pGhgP1ihu9XLJ9mewCZEb6qG8L+54xw5qAwtL6587g7PXS0/SVyw0RxLtC
	 pifWtNS8Yj3TkuudbqaLzzroH0C/eHDrGuYUaFqGI6sQQLCFd8T9JCvp89q7JgGcYSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795930713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=zcwTnVts/X5PyCCR2Vmw6pDhMedjGP0JI/o/WZVuxp0=;
	b=uP/SA2dvlmWe+vbQmWW+gmI3fG2ZpX+IuEvBfH9Wnn4QfQ7RUfv5WPuvp5G1SS/l2kZ9
	 JmHS8wU4CZWgG/jlAnI8UUWFjtaGC5fLuVnRojw5jyngiJSjGlXFUucmU1E9ALzFVTcpc
	 Be8iTPMOqbHJRtbuqV/KAlc7cEuUydsipAsSncyzq2GZL7TAgfH6fwRLfRW/DjhSgnlo/
	 8p+ndC/8Nr39l68HE8cYKyOAj6WoPGikHeW6n0OXg0ahJ2vE5LfxUwkHF4DehtSFn2218
	 iSXO59ebc8Thsvi84Q21lvBuzi0AbIhn5m6/ffK+vGd90HDR3pwklFxTI4mj6M4sYqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="qb/xt62/";
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8E8606A32E
	for <cgroups@vger.kernel.org>; Sun, 29 Nov 2026 05:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC8E8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qb/xt62/
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67dabd38cdfso9416067d50.2
        for <cgroups@vger.kernel.org>; Sat, 28 Nov 2026 21:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795930712; x=1796535512; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zcwTnVts/X5PyCCR2Vmw6pDhMedjGP0JI/o/WZVuxp0=;
        b=qb/xt62/LGkYtIcQIIL5vnWj5r4sonDK4usDdjZ8Kdzl7lp9mYjomfMEXXUDW526m3
         8x4RibidFMergjEUwhqeSkILVOX9R6avBb5FvFaWgJkKWkwnMvPGSytIaAKNFiS9ULtG
         YaK6tQVkIS/RVc+hTrI9cVHgiTPOHZWPBvuC0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795930712; x=1796535512;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zcwTnVts/X5PyCCR2Vmw6pDhMedjGP0JI/o/WZVuxp0=;
        b=mAOp05XWfqPb/dQFryL02DUgczYnCtkt9Hq7e83HSCmzJFwRLeDSFY6yxxPzbiRnuk
         wfB7YsN8ITiSq6fA/st6CVdt4YXRbmITENYMkXry9MhLeKAfmXBJ6BBHUKFycjCAoESq
         bXPcG3gjKxYlMsV4yh8OBIaTKINtJ01neM4zpLkD4K/r2ex2eICX/VmZcOmyLCmJuHRf
         2+ujwxYnzEulf+l4gIZeLiG1kWQmJp0vugZz1MUHAWGIH8xjwuSXsEMmV3rJdnS21G06
         8Tl5KJmBwLzj7g2j5enfGh/NHEioHzWp447G1U6fDF3n5P9Kbl9sRrlQ1cTvff2n+LhH
         fqtQ==
X-Forwarded-Encrypted: i=1; AL+hErEk9viAcAyy5YkGYiu5LX1xe24o6T/vo9/pc2B1x4JlDblC3CtyvOWLw1ZNDrBLmDPMiyUuS/H7@vger.kernel.org
X-Gm-Message-State: APuU4Z8G0tXrKDHDFkeHQSkNkJHejXEAlvA9ZVvMOahFLC425E+/T3eM
	xSvBb/UGihKzkXOGdPbJtTSNLFYv+13UY633xpUa+h/JcLetWOC6ecdCTa5oOMnhpRw=
X-Gm-Gg: AZFdTZci5pxzcefKqCfhDqeILxySXgs9JHHb3uO5IXFiipt7slA+xfgbPlIMtP7zdHv
	IEOzmR+++43I2xlXJ4yZP8+xKXWT56oxsWpved/5utTdHl186IP8CJGxH9lTOKC0Fnb0Q79W1UE
	WKANUUKH2ocCalbgAbF9XVqw+OGnRxZRn9bd3Tl7KQY2EHCKws5R3dzTfgg6+q3eLmjuuEaDzPl
	XA9KB4AYK4g8g3hKqwPql3GOHX6uV8+lriBudKuGHVgA9VZTD79u/MJCC7VcUUCcBv/kFBwrDlJ
	UXfh4kM/OAlvV1XqYOyR3WkukObgWhQuR+oAjS0RNcr+tAAxiwsjOtquzLBWsEGIxY37D5aCiFW
	HJaVSWK2OdlgI5DQUepE4FVUE+WR1xBrEpLfFdj7gz48wNxOETB566H76bpIVFutCvE4oomUS9c
	oBOBniwXBOcnws1kwVkVME7MEMG5TED/7aj3bgFwwMfgn1q+/GT/gjIeR3oSWfkhbRYg2ASWbcT
	noS8IfPcNxq7eOCoe/m2Hd8bvyaOlJcouaamCVp//tHdgLCHO2ljE6pR08AVLMiSt7gl1wXLF+K
	79xlLkSsjmQww644R0Y1A0/5UDn6i255phdezUCM7nQWkSPqu0oBoDiPtLrPMn+Ex8+OYzkPzHM
	1Ig22DVhBaxiLLrCcaIwmsiWLvsCcirVBAqui0P/LLnrof+/x/Kjaq8cUw+YRYm3c10UN+O5+tZ
	RXnVjBr0ahHwFOSv1T4pEaatsKkD3dtC2Qc7DtcGhLVG1+dht9P1GWEJgqIcDYu4I4GH0AGq1/R
	4R3eJN0BJBHWXi+Df42BsA=
X-Received: by 2002:a05:690c:620b:b0:8b4:c2c4:c5f4 with SMTP id 00721157ae682-8b5205537camr111111547b3.67.1795930711815;
        Sat, 28 Nov 2026 21:38:31 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52030ff10sm111104947b3.33.2026.11.28.21.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:38:30 -0800 (PST)
Date: Sat, 28 Nov 2026 21:38:27 -0800
Message-ID: <6058cc3be190392debbc8402ea8479528eb75599.1795930577.git.chris@chrisdown.name>
In-Reply-To: <cover.1795930577.git.chris@chrisdown.name>
References: <cover.1795930577.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 3/3] bpf: Describe cgroup_iter's fdinfo path for paths
 which don't fit
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Serge Hallyn <serge.hallyn@ubuntu.com>,
    Ingo Molnar <mingo@redhat.com>,
    Peter Zijlstra <peterz@infradead.org>,
    Juri Lelli <juri.lelli@redhat.com>,
    Vincent Guittot <vincent.guittot@linaro.org>,
    Dietmar Eggemann <dietmar.eggemann@arm.com>,
    Steven Rostedt <rostedt@goodmis.org>,
    Ben Segall <bsegall@google.com>,
    Mel Gorman <mgorman@suse.de>,
    Valentin Schneider <vschneid@redhat.com>,
    K Prateek Nayak <kprateek.nayak@amd.com>,
    Yonghong Song <yonghong.song@linux.dev>,
    Alexei Starovoitov <ast@kernel.org>,
    Daniel Borkmann <daniel@iogearbox.net>,
    Andrii Nakryiko <andrii@kernel.org>,
    Eduard Zingerman <eddyz87@gmail.com>,
    Kumar Kartikeya Dwivedi <memxor@gmail.com>,
    driver-core@lists.linux.dev,
    cgroups@vger.kernel.org,
    bpf@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

bpf_iter_cgroup_show_fdinfo() says that if cgroup_path_ns() fails, buf
is an empty string and nothing is printed. That isn't the case for a
path which doesn't fit in PATH_MAX: cgroup_path_ns() now returns -E2BIG
with the end of the path in buf, and fdinfo prints that.

The end of the path is still useful to show, so let's update the comment
to say so rather than change what is printed.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/bpf/cgroup_iter.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/cgroup_iter.c b/kernel/bpf/cgroup_iter.c
index fd51fe3d92cc..12e702e421aa 100644
--- a/kernel/bpf/cgroup_iter.c
+++ b/kernel/bpf/cgroup_iter.c
@@ -251,7 +251,8 @@ static void bpf_iter_cgroup_show_fdinfo(const struct bpf_iter_aux_info *aux,
 	}
 
 	/* If cgroup_path_ns() fails, buf will be an empty string, cgroup_path
-	 * will print nothing.
+	 * will print nothing. The exception is a path which doesn't fit, where
+	 * buf holds as much of the end of the path as fits.
 	 *
 	 * Path is in the calling process's cgroup namespace.
 	 */
-- 
2.56.1

