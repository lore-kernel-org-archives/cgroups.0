Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150373;
	b=I133/MpSwQrN2fUa99lU99EewnSRGOuhpg7bLEjzJtTXCGUgBwDeAYcat8JjsZ9OTA8S
	 q2ZJVZhwHGPVZWhQYrMTiT9m2zDBoSdqB7/Hkk+CYTrOnRGvQx5soG8J1ReqvJCJtQH87
	 2o0Hb61Xc/Kf7MtzpDbRRs2onmjI5QQWfCCYqmcrPZjmZbVww7DLFhLmsP5ZaJQHWX3qL
	 HYMN+xIAVGhtByLrc7eBxzEQDt59sM6ZtG/JU4+tquujQMLvWeGvMqwNSIRgKOvR+0awL
	 uvo+m0GMfB0HIXqokzkv/jE1Jt6GZNH8fWk7WRVbph1e5PajV1jizMxBp4ixJXOjfPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=aqDLgwVCUHLR/x4PepRDKHCE2o1Mlb00uJUmWcFod5o=;
	b=RtT03VZj6ymJWgLgmwM3Bbc3SiSVh/CJpHjfMz5Ta6yrjdYHQ1in4mFDYrHt69Mv67mr
	 BdJ/ujCP5aZbumKsnw8/tllv0wq8q9Jrhw6RFqdYwnI7DtdWXkLNxAWNblAFuP5DS0c2F
	 ZtIT3Wf9zaQWx3tUO3KHDS9pbXwwdz0e+NiCRpCaGLXPZgBS1Yp6eyT7AGF2T54FIfmBM
	 q8R/og6keW6Lf7DWp0/6SbRECIwmprlxvpXzOlDm8Vis1sV7/3T9hU5SWs8cdD/89ZLNd
	 9QElCJB9bTcOufpssKqhwbOkhxvpQLUYyTjUp1OzLRaMU8CnQesfNfqHzawug4ZBNfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0V2Hw0v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52B2606A31A
	for <cgroups@vger.kernel.org>; Tue,  1 Dec 2026 18:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B52B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0V2Hw0v
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f05b465cd1so27508555ad.3
        for <cgroups@vger.kernel.org>; Tue, 01 Dec 2026 10:39:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796150372; cv=none;
        d=google.com; s=arc-20260327;
        b=Lk+KTwff7F4VZvSsIMseBBSqHdN6xOrIdL/+HKRFTGqsyn8aD8ngKdk44e/aa9LHgn
         DpQyjQM2m44QvhBCfUqbkwoXsBsVSKuv4+hyudH1+HhDWYuN6nj/KQcZMqjBGhHD4Ar3
         S2l/b+EM/0PcdoBjIbmyML0Y19ZxSfINx6yI426WTJpDuZIVl6CeJdoksSZH4ZkwuicT
         YTFKBr+jnvZNOVM9I24Giu/KvAtzxRoe8wwVbYwY9p7bZdegdumi0j7gds1WvG+ZvrVG
         VLTPf1d78rrfJwO/uC2KhFdeA/VxOK6YeCWj80XOgfqH7mAENw0rgrzkRcfqWDAYuF0V
         EuOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=aqDLgwVCUHLR/x4PepRDKHCE2o1Mlb00uJUmWcFod5o=;
        fh=YoeXAvjafExkpksgFkjF7Y3incza32sd/GmDLtPSz7s=;
        b=J5ruuOGhSVbd8egvzXyIs+bIndLlIxXYLiQ0SrxhYH5AYHqaE3pq6t1Gpv/jjnqueq
         bli0FDixGQjuO2j3xDPMxHWZwPSzqFeclakgrD1OpJyaa/cIJS93+RvfE1v83k9JX9GT
         fr71Aiq3oKDneBNIHqz9m4DenkEmUKaWIW9fwV3JKGKxMGQxUAfKlNc5sSAFIJb1Bzx/
         PWOxQWyU4RSF2Z887dPdAfsk1nXmZXenXVZVZFAM7lfQ9v06tIMTNpD8S1JawYf5JQix
         ICJwX/jLDfs1y6koAKhJO/YS71t7pUWiP69Lrd4hyJtzgR5tpJv/s+ZtPrnqffnqPYn4
         rNUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796150372; x=1796755172; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aqDLgwVCUHLR/x4PepRDKHCE2o1Mlb00uJUmWcFod5o=;
        b=f0V2Hw0vrA35PCoJ+9DK+NSESewBIHJb6nwkRuD5GB7/HSzoNE6Imfrg4vvhjD2cFE
         zAUkkCimOSJmvzBxzdRiU1fc2bvDs66A2BvxMDisNoOQYxXexwXBzver8pHLHLqW6BbJ
         PdAPNPSpFzrEHGnXEKxmXrWddHhOog5spsUOej0TQBvkz8YWRaWrojRZ2zFi/uBRYFko
         XyNvlzlxhya+PwILHLmzPF/T+56qasVPNwpca5XOLLXF9bN3zDglDYi5Nw03KKB0kp6Z
         3QaOXUS4LAc8bJ/EX8KvNRKqbRzU/Co3MfgsZq2yVfXtsqGs7dem3Jk6Er5cS2PcMZx+
         unzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150372; x=1796755172;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aqDLgwVCUHLR/x4PepRDKHCE2o1Mlb00uJUmWcFod5o=;
        b=12jdhEV3PUTG8fnPlVYGZrUgXaY9e4hox6dBYfsQEqsRJyZdFMcZCNk8+aViIl4awr
         vD7jZw6CjW5Owu0lD+t39pThwerOwvVzM0IOHr8Yl7gXz0zQ7tgeNh006nOiT2OCdFfX
         Y20ZlmdrLNoSIjnJVu2GWcJURWXKhRMyv3zuuZpzyL8hvZaH8LvuwrOoWpalS8bDH9VS
         vsxUWeE+8T+Eq8Oa54WLkp1OT9U0YSlZvaVCuwLf+JgpQIor4s+bY/fZ8ppCRXUo3oMG
         KZDgcTcys7QNGl0EGizsX3UBf4LYti4p6gQAUVPP1xDzTM98qwYBl1cJnR6xbIjZu98/
         w14A==
X-Gm-Message-State: APuU4Z/tKVKbWQ9TjiUh0yMWcNlx2Bb2+vrZmyr2lO2m6hk/4QspffnK
	rHBXR7rjt0dhZd4zdztGgVbBDCunlagqKm3167aQBJ63Z5S4H46t9UhpZzR5BbXhGoN1ey6Lsge
	a3owJIH53naMAAIH1pSerHBQtG/+Pnm3r2w==
X-Gm-Gg: AZFdTZdxEmu5/ox8EcFmvNYOWuQ5p9V8h7UYt8L5R/tUVcewe0b2Wgob6heMNfmESP/
	y+Q2OCcklgP9otfVsSp+2C0CJkW+6WC5E51EzLZWFMJT7xPJioRHFybyxLU/e57WimV57OeJTIS
	UlNaPKnXLBygAYrm+gDSaLH87JFUW2GUdw9rLNEaUt9ECqn4UfG+vSy76JpEZojDRJLj0kQBQsx
	E0drn17QxM46QhxFm8p+tBp+D6BVk16V7jEJ9Lto+H7AqIY0k7SGR4mcz9KLJJYGqnE0uXPnUjn
	9qjYQIQAA61Z+VcMBuXyIn7SoF/ZYk6gDTESEQHS9VQ26Q9PNCsO7eM+iOpCrmWKytC4qIfyIy8
	cd8CdGRI4Q4u7NzKSoXUfpqMcCyBmU49I4vo=
X-Received: by 2002:a17:903:32ce:b0:2ef:ed25:514a with SMTP id
 d9443c01a7336-2f03f16ac68mr386245615ad.44.1796150371924; Tue, 01 Dec 2026
 10:39:31 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 10:39:31 -0800
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Artur Onysko <onyskoartur@gmail.com>
Date: Tue, 1 Dec 2026 10:39:31 -0800
X-Gm-Features: Aa3M54oQhsWbneNfYD7iONe5-IUOCqtI6gpJQ-OEGAm6kAZ1q1qFSuXNNt430bU
Message-ID: <CACarHMtphCMQMUDndNVpwYwKeAy4_6BSbB9rbSDiK5DO_wXH7g@mail.gmail.com>
Subject: [RFC] cgroup v2: document freeze completion separately from task membership
To: cgroups@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

A checkpoint controller may first request cgroup.freeze=1, wait for
cgroup.events:frozen=1, and then enumerate tasks. The first flag requests a
freeze and the second reports its completion. Explicit process migration
is still possible in a frozen cgroup. The set of tasks observed by the
checkpoint controller can change between the completion notification and
its enumeration.

Could the freezer documentation include an example for orchestrators with
multiple writers? If the caller needs both a frozen cgroup and stable
membership, it must coordinate task migration separately. The example
would show a completion wait, a membership recheck, and an explicit
retry or failure on a membership change.

https://github.com/torvalds/linux/blob/693c2e04e3f1d4c59af236e1211b7b8cb165a790/kernel/cgroup/freezer.c#L63
https://docs.kernel.org/admin-guide/cgroup-v2.html#core-interface-files

The evidence is the upstream ABI description and the freezer state
transitions. No kernel behavior change or runtime result is claimed.
Source review and this RFC draft were assisted by Codex.

Thanks,
Artur Onysko
