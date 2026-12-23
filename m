Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005119;
	b=iUx7xtNIqXVGrfvXus6BulNntJTElZMbiItt4LWOyYSZQFwcqLdKmmQ8yTnLvNzODiWs
	 9fuVAlMWQgtHtvDNZm5LiXc+e8ua8+fQRHY06Z5j/lpr1K4/HM7yKKPbVRYdMAh45aowO
	 3zrR0eSDMiWxYv8RPDY5x1zmwUJsVQVVZqKU2xGtJqdhv8SzuUELwilL1z7ZPQFu+eQEk
	 ThheWIbsPl3+TSJSUGC9iQHIxTpbifOmdt4M7GiDSFCipbp3a8fML3H+oQm5AhobNg3CC
	 VTQRX5QnrMsZqPOKQRJhgcLU4f3kP5k+An0GaIFGnDNtAAbsetjLCuPGZLcZOLC7rBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JUSPLTSxYDTzE7T+WjXHGQ3lk6tZ0LKqOLqfaWMVNyE=;
	b=39xP8whgZ6exdhgqQZNoslwuP13V7IObE2f4Gd5720AyxJx/ASG9kSDU3nrRSWWf9ssY
	 MIlcFuhmpS1tAd2KrW2xhNJKVUNg6I72ncR8FoDeNScF0UTY8l22XlJvA9X0FIJ8JQF7Q
	 nmTVjihT9skzyaJSQLFR/Z734oOPhQPp3kAscvN8Ogyirwjr2j0KPugWg10+akgOf4S7U
	 cEUMznQXwsiyhBerj8rU5DP6LLiws5SmOZwWIhgv/6pjORuNWSn9L/rBn2NJo1+J/7Xdm
	 8LBzsKDBPGWrlh2lHqPtgU0vGAr1uV2fn1n6i9ERvtcvYD/vxSYuaJbt7GXkpueHp+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFGmdVZn;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720CF606A31A
	for <cgroups@vger.kernel.org>; Wed, 23 Dec 2026 05:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 720CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFGmdVZn
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b9893509f3so966597a91.0
        for <cgroups@vger.kernel.org>; Tue, 22 Dec 2026 21:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005119; x=1798609919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JUSPLTSxYDTzE7T+WjXHGQ3lk6tZ0LKqOLqfaWMVNyE=;
        b=bFGmdVZnx7FSn6d1Eqv8hAqNo3dZgXIAYp/Bm2X7z0UFTrNI9KpXAQTYUDWcmrmfmn
         tAOkeJPdVDTtgAK+t+5co+Fsjodz2Bef4gblXIOl1gbzujozTbSHBdTTc/mt9Ecu483i
         ptQEMG43hL/6B8XY9i0Fm9j4b6cjSAJtbtOGTBgxZ4XpEvTDV566nNAdY0lSpwqnPa+/
         Ywbw0oRVgcVYGJoIATxoK07rx7sgXLSq4G/Qe95bFVo9XAst5/Lp0ZWV+xjKolrt0pGv
         drLvw70JyaescFpWBaFT3d5FW0097foQM85Ke2B4F7VHmbJYfXVzBHDzTQFPzp1tIov5
         Pr8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005119; x=1798609919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JUSPLTSxYDTzE7T+WjXHGQ3lk6tZ0LKqOLqfaWMVNyE=;
        b=C6IO1Nqfc0O++S+bEYQ4tr+wntQIVVMCe6TZDPQm2rm5UMqu+Eyyoec/8X3mEJGwiW
         p063uMEZPlAK3941m1DOot0wMnfs3LPoOBji1jUrxrNeLx0/sFK1vpNOepb7tyXDPO3o
         4N7k/VVvoWzpR/C6KCpaXD4arrGcQTjcw5j6UdIr1H/C1fOzlzvXPCQmARpwz6qjAt/Q
         isboja3p3rcxxlij/feqjpmr9t7nQ+3lnxY7nsMpKIys/ewrynmx46CmLnN2ef1JqlQb
         ttxaZMS2jbgh4bSp2Lo7ChOv4cpYNLU8cbZZS74aXBxT531lwPc6uu0zB0hyEcmWXOEa
         sV+A==
X-Forwarded-Encrypted: i=1; AL+hErHMCcD2UGXJ6OnIQZqJY0mkOFKvrjX5YjqBt5wsL085YIuLwH2aVKmR37lnu5vsq5yqOfz+1U5z@vger.kernel.org
X-Gm-Message-State: AB4q+uHC8/fevHAmkRSboYPyI/MytVOV0n+YOLVTjgE6N5rZ564b8ySW
	Hl0Dc0w+U74LgtZehVgcPyb6lJ4PTappatHw8VnWC6j9Yigc/RZqfVJH
X-Gm-Gg: AZFdTZeihoHL/KdE9Fk6ATjymPI+MkAXO/qGSQ3k72Fol6MFfRUKPXtxT+ja4kIid8U
	tX9rC+INOXAeUUCToUjCe/6yGUjKi4jeZpUXhAFJRqBzPRP1sMBofMxkLRCwKY1S6ZvUmb1vXxX
	/WKeUY8zDW256dbLt98BkMzjq+GsF2qdJoqLqxPkQT2lSAkF2wzbUKNxDlbiKSEv3rX6sh+jn6f
	H5X8HN1uWgI7Y8CqO9bqxr0bOhNC89Kt9xlHWKaALr2XmP1Sb3QrqGz89ssUTsHUTRE9B98Hk+A
	sPOccafhxjW5nMLzF8D1bthV9VxB51ia/1PQCliLEpt4SixRACm6emO9f+03xPDp27HQClE+Sq4
	vNiZKHAameElG275OmOw2E+5vFh6YPd32yK4efh8Un5vPkjzh9x08ZAsRQLvQ7XRRLTwKhm2bAZ
	JunFNCTZdY287noROwHl63NpTN4VMNGKhDbnkmB54bJ/QAzZ+d1Jr5AZSxGlOkZHOCJnQ3regXw
	fsny0jBqpfpc917XUPvPpf0rMWXmCnyyudjL9XU9Q0zqbIhUiSv8imwMX6gzsT7pMxOvb645iJ0
	Ckj2KqCMEdbsmfNOkBMvAVQbjFnaEiP6UQWmirgR1CdAl+APcsl1myd+LYA1qQ==
X-Received: by 2002:a17:90b:3ec7:b0:3bb:98f3:ddda with SMTP id 98e67ed59e1d1-3bbbb7d41b4mr3739444a91.44.1798005118651;
        Tue, 22 Dec 2026 21:51:58 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd5be0efcsm3713107a91.11.2026.12.22.21.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:51:58 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Willem de Bruijn <willemb@google.com>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] inet: frags: charge reassembly queues to the netns memory cgroup
Date: Wed, 23 Dec 2026 13:51:37 +0800
Message-ID: <20261223055137.2751746-1-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <willemb.256c4de5afa9@google.com>
References: <20261213081138.2237272-1-flashhhhha@gmail.com> <179746647810.3147.4254481929577127743@kernel.org> <willemb.256c4de5afa9@google.com>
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

On Sat, Dec 19, 2026 at 03:48:02PM -0500, Willem de Bruijn wrote:
> Both medium points look valid.
>
> The series also does not apply to net-next currently.
>
> Please address or respond to these medium comments and rebase.

Agreed on both.  They have the same cause: the queues are allocated
because packets arrive, so they are charged in softirq to a cgroup that
did not send them and cannot reclaim them.  A GFP_NOWAIT charge then
drops fragments for a container that sits at memory.max with page
cache, and whoever created the netns pays for its traffic.

The problem I set out to fix is narrower: the owner of a user namespace
can raise ipfrag_high_thresh, ip6frag_high_thresh and
nf_conntrack_frag6_high_thresh without an upper bound.  Instead of
charging the queues, v2 would not let a netns owned by a non-initial
user namespace set these above the current init_net values.  Such a
netns could still lower them, or raise them up to the host's values,
and could still hold that much outside of its memory cgroup, as it can
today with the defaults.  6LoWPAN already does not expose its
thresholds to such a netns.

This partly goes back on 52a773d645e9 ("net: Export ip fragment sysctl
to unprivileged users") and 18dcbe12fe9f ("ipv6: export ip6 fragments
sysctl to unprivileged users"): writes above the cap would fail with
EINVAL.  Would that be acceptable?  If you would rather keep the memcg
charge, I could charge only the queues of a netns whose thresholds are
above the init_net values.  That avoids both points with the default
settings, but needs to track per fragment what was charged.

The patch still applies to net-next as of 73726e7bf8e6; the contest
failure was a conflict with the pending net patches of 13 Dec.  Either
way, v2 will be based on net-next after it reopens.

Thanks,
Yingjie
