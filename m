Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.177.127.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073039;
	b=vH2AVZCWnQMmJ1zFrRxzVwuB7L6HFWU66aY7UzFKqsHQV2XX7n4XCV4JdHUqV/R1vqiG
	 IJd3x48az/PPPSfhs750b2/4GBl1J/HA4PYq70k4ekzfgoHaWYOMpiBkmG07Dx2EsxsM+
	 QGAqmrW7otryE7xDMmqF+KiCtLgdabl3n6ZOmXb7fQAIh7uDuxsL+tEZqLM+lGMfW6efG
	 sIt/wWjP/8EBmZuqypMfSjSoXcFQbi3OrAFJu7fXpO++ONk+E8vKr86nAxtL4ehMy9/XK
	 yjZg4J4b+V757cYt0FsL7OzAISBsbWKOG2mrLU//1XRbsOtZKSKtG9hbtb98qXHWoJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073039;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:Date:Message-ID:
	 X-Envelope-From;
	bh=Z5xwyVrPt6HpI4lWbIXAlwlQJb4vV0boazS5abQ1uMY=;
	b=dDnqMPN+RJnjXeCHasB0PiR+cCt5W0M9jy9WemMiP+L+t35mhCH38qseruEch6P9q+yE
	 XWWBT1meETZrPGTI5F1NIoiKDM7GMaf79uUkK+dcyzUr0TFMhHHtZkzHP9d6ndu9IzaaX
	 J3GNtlwNUYt7WSvo5BzL4bfOEGmWo6UQOPvu5hw8MI3601cKH6u1rT2fzmmyW17M+jpgt
	 Z+XtmhVvhL842sAyb1aR9X7EqNy9GwXq35xyiDM0ArmxKHknkolI6li/Ry9x6ZBFALRpP
	 PeZbum6JLUoCSZ9nsSFSaUG913TYWHm0b/8diyNPWEkKhkJu15qZsi4TkMkHym+mQXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=oBd1O5aZ;
	arc=none smtp.remote-ip=198.177.127.196
Received: from out-utut-a196.jellyfish.systems (out-utut-a196.jellyfish.systems [198.177.127.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B22606A31A
	for <cgroups@vger.kernel.org>; Sat, 12 Dec 2026 10:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6B22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=oBd1O5aZ
Received: from [10.18.116.108] (unknown [151.145.76.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmk0M0Wtbz2x98;
	Sat, 12 Dec 2026 10:56:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797073012;
	bh=Z5xwyVrPt6HpI4lWbIXAlwlQJb4vV0boazS5abQ1uMY=;
	h=From:To:Cc:Subject:Date:From;
	b=oBd1O5aZyH4TSNyjE0ai/ljdTRIs/2+TI2xvd5NQSbe5kP436oGclWnR1Bj73gFhG
	 7sYnL/vbbbKYx+tcWrH9awzTdXLSfNFmP9tFRmpw5Xb6YoqQY+Y1QoZ3aZN4mkcqsG
	 ji7K5VebEqsxXzF4JwedYqH6KC8qfJsDzlgVIobamdgzjWxqXobFd08OKKanqXiBBv
	 rl0U+iGLCkOc+UyuO+Ylakd0duGUJIuZ0JLEFO+x1/S6gK3AxrCVWDsV7/LvTEv5Ak
	 M0InmIpg68CVXQw+x2xm8pt8ytkeW7fZJsOZg5BBemqlAL2WrtvEp9pGTXptSrOr5+
	 E/Z1DD6aH/gZg==
From: Tianyi Chen <hi@tychen.cc>
To: Tejun Heo <tj@kernel.org>, Josef Bacik <josef@toxicpanda.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, cgroups@vger.kernel.org
Subject: blk-throttle: should wbps queue an empty preflush behind writes?
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 19:56:48 +0900
Message-ID: <179707300885.691120.12354566797053201528@tychen.cc>
X-Envelope-From: hi@tychen.cc

I saw Litestream spend seconds in blkdev_issue_flush() while
replicating several databases in one process. I tried to isolate
the queueing part without involving SQLite or the ext4 journal.

On v7.4-rc6 I set only wbps=8388608 in the parent cgroup's io.max.
One thread overwrites 4 MiB in an existing ext4 file with O_DIRECT.
The other calls fsync() on a read-only fd for the underlying virtio
block device, either before the write or about 50 ms into it.

                             median fsync    data bios submitted first
  one process, before write       0.8 ms            0
  one process, during write     446.0 ms            4
  two processes, same leaf      445.8 ms            4
  two processes, sibling leaves  73.8 ms            1

Each row covers 24 calls across four KVM boots. In all three
during-write cases, four 1 MiB bios were outstanding when the
empty preflush reached blk-throttle. In the same-process case,
the median time to resubmission was 443 ms, then 2.9 ms to
bio_endio. Median write time was 495-496 ms across the four rows.

Moving the writer to a sibling cgroup helps, but the io controller
doesn't let me put two threads of one process in separate io domains.

With only wbps set, does an empty preflush need to wait behind
every queued write from the same leaf, or is that just a consequence
of sharing a FIFO at the parent?

Thanks,
Tianyi
