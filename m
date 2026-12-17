Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509983;
	b=lYoF2PvbIeUSiA5f6Dke3J+uQ5UaURe/FJYygO25Mjmo1IrCW5/gFI/MHVAPQVrgelFr
	 XyyGG/7XHDRfQ6VD/yT/LnoAi0tWxbn8Z1xQCBr1tLr+/8lR6wEP3i2kRNxByERtRs0TL
	 GDqCaacIlepmXmdaG0VJDU0cJZN7+5hNfOHXQ/8vIASlUnK5x875NaFZcy+6iTAcf+0lg
	 mkS6aXG7xm9Rneb2RUzuoychfEH5LsjfT4F5JTUndytwNlll43+DqXUrxQ1H7HDVkQXZ7
	 X04kshg8T9Ms8ln48HCKonYL7Jz7PVchBy/5FwedriNNJ1r9Qwh4ZuxrkWcI+rQ8XlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509983;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport;
	bh=XyYa/5o1BVnG95sXQMUUmQWs9qcFZ5XsX2tu8t8WijE=;
	b=z7eNq/C51XSr0MfBqUy4Gh4hOoXTb/L8mbwsnqqHw+zdR8mRQjCcgyaDPZqCI6y9Qi7A
	 ywTLuDOClF8QXEazvOlK/Or/SPEzEG/8CjmQy012vARAdsmA88XaAQsbvqM3CkK4/GP5O
	 UIoRrFEFBk4x10s7KWHD8DpgsNo3AJrE21a9wyLk3wW9nDdQfp8mMDre744IGI29pkUu1
	 sxxn0+4+tiAhi4m+XW8fNjtZGcIsKqMIzqTwFY1cR7CU1apj92pCvjiYrK2jQadrBXtkS
	 im1UnQ5OxKjb1CEyC3ynVPfEU88zsxoOieZ4e1ykntB3PmTH1gGw7BxMVhZZs/kN3SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucasjacques.com;
	spf=pass smtp.mailfrom=lucasjacques.com;
	dkim=pass header.d=lucasjacques.com header.i=contact@lucasjacques.com header.a=rsa-sha256 header.s=s1-ionos header.b=MJHsl5TE;
	arc=none smtp.remote-ip=212.227.126.133
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D9A6606A31D
	for <cgroups@vger.kernel.org>; Thu, 17 Dec 2026 12:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D9A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucasjacques.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucasjacques.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lucasjacques.com header.i=contact@lucasjacques.com header.a=rsa-sha256 header.s=s1-ionos header.b=MJHsl5TE
DKIM2-Signature:  i=1; m=1; t=1797509973;
 mf=PGNvbnRhY3RAbHVjYXNqYWNxdWVzLmNvbT4=;
 rt=PGNncm91cHNAdmdlci5rZXJuZWwub3JnPg==;
 d=lucasjacques.com;
 s=s1-ionos:rsa-sha256:WvkfN8o7IdkjT5LRwoXFSc5RUo1v
   KJC7xUUwdDOVi5CYGq8//Exl5L1UROLRqO+l/dWHo/BdGeY0yhJvwmNt4CwsATPPMPk1dpAXPf2
   1SVx/s3SYMA9xxUmWg3oFGCbtA7T7HVuIQRE680nUBvz/IsHHee9tR9lWkkyGdAgXdC2OtUpJ6W
   xjLgDFx80aj1CnnlRXLoe5LP9hhUkTGX6k/9mwSCe0ECvsfn6FOJaJR58YOgsQjSeNjJLHoUUW5
   IouTMgsVYIrpUDrdMQ8GD8TxUmgUzyDCod48BzfWK9SOlH8fw7b3ev0fnHU8hXPDBYywqjo1rtD
   +nn8nwWlg5x77Q==;
Message-Instance:  m=1;
 h=sha256:
   XdHuf8+5oO1pU7mYbl6/dVe+/5OyLiXPkJGP8FZxsLo=:
   Alz8IAtRJWOBq40j2zON5lN2miVaVn1iE/qa4o/+r9U=,
  sha512:
   kbvWC1J2QYnwcIGb0v0rlGd8CTNvuEWXalU/xr+X6cSyTyx/CiCsI3BdnPl1BvWMkvTkhE5DT/EolhaU0x3KZg==:
   YWp5sg/18bYDKYuV6Lhm28RhLgZ4LRToAMpeu+ET4w4fIBHZ6/oYlDlR9Il9+vWoC2ps7bX4oESndzh2VllExg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucasjacques.com;
	s=s1-ionos; t=1797509973; x=1798114773; i=contact@lucasjacques.com;
	bh=XyYa/5o1BVnG95sXQMUUmQWs9qcFZ5XsX2tu8t8WijE=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=MJHsl5TEHGCuCi5w5QxZ1G5U3NmG2zwcYFEKzX9L5yEVzX/uHaFbwVIjaTuNCfEw
	 Z4HRyu8H/LIHPGRGR9kSmEhBXjVPlQPsA+R+InHktrIh/AZjN9h8jmJyElMBTNpnM
	 s1Gt0ZPIjseFwwSkiGnhiePLYU3FAy4zDZRXRI8zvO8bj4PJKsI+vPK/lg73lOrFg
	 ZGG2yj6Cu1rtt7hmqZ/ZBk/inpq+6u5WnFadoyVGQ9buLP/5xfX/Q7UXp9ytqblGQ
	 MWbYMrVlGCZrU1/04vCOFGXHVlDPGFyp58WEpzsSsspApJvUk2sEfW41Bjq4l6EBS
	 FzFIRzAt+Cgu+qEAwQ==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue009
 [213.165.67.103]) with ESMTPSA (Nemesis) id 1Mwfj0-1yanU72eHi-00qrJS; Thu, 17
 Dec 2026 13:19:33 +0100
From: Lucas Jacques <contact@lucasjacques.com>
To: axboe@kernel.dk
Cc: tj@kernel.org,
	josef@bacik.io,
	cgroups@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lucas Jacques <contact@lucasjacques.com>,
	stable@vger.kernel.org
Subject: [PATCH] blk-throttle: read jiffies once in throtl_trim_slice()
Date: Thu, 17 Dec 2026 13:19:29 +0100
Message-ID: <20261217121929.33229-1-contact@lucasjacques.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:ervjw+//Je9Bwi+8l0ERsS63En/qsoEEVwTIAqq9kRTnWjutdnh
 QonSvee5eyvAwk6AYiik76whv3ccPPXuQioRKlUYv0qp1zL6rLFBb486yBFlbrsg5uORJnd
 iUON4YdldlvRCjtriyCVALztyyEXnpinVXf8nd5KovspkQcHJVKiR6sQxGL7BTyvOCu6gfP
 3HnzMWKi2LS1W2VhU4SNw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:bcLDmvpftLE=;+TPLnrVgWxA56+F1dyNnZMwWyeO
 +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
 D6NqZJOqw5I2ZfHZGwxEGjDiBtlYwFY=

throtl_trim_slice() reads jiffies twice: once to set slice_end and once
to compute how far slice_start advances. If the CPU stalls between the
two reads, slice_start can pass slice_end, and the next trim of that
group hits:

  BUG_ON(time_before(tg->slice_end[rw], tg->slice_start[rw]));

On bare metal the window is a few instructions, but a guest vCPU can be
descheduled by the host right there. We hit this three times on a KVM
guest running 6.12.12, where any parent of an io.max limited cgroup can
trigger it, with slice_start 1-2 jiffies past slice_end in the oops
registers:

  kernel BUG at block/blk-throttle.c:585!
  RIP: 0010:throtl_trim_slice+0x2c6/0x370
  Call Trace:
   __blk_throtl_bio
   submit_bio_noacct
   bio_submit_split
   blk_mq_submit_bio
   blk_throtl_dispatch_work_fn

Current kernels need a longer stall, more than two 100ms slices, and only
a group without an iops limit trimming for a BIO_BPS_THROTTLED bio skips
the slice update that would repair it, but the BUG_ON is still reachable.

Read jiffies once and use it for both computations.

Developed with an AI coding assistant (Claude Code, Anthropic), which
analysed the crash and wrote this fix and a reproducer; I reviewed both.

Fixes: d1ae8ffdfaa1 ("blk-throttle: Trim/adjust slice_end once a bio has b=
een dispatched")
Cc: stable@vger.kernel.org
Signed-off-by: Lucas Jacques <contact@lucasjacques.com>
=2D--

Notes:
    Reproducer: block/for-7.5/block plus a test-only mdelay(500) after
    throtl_set_slice_end(), in a 4-vCPU QEMU guest, with a parent cgroup
    limited by wiops, a child limited by wbps, and 1M O_DIRECT writes from
    the child to null_blk with max_sectors_kb=3D64. Without this patch the
    first delay hits the BUG_ON (blk-throttle.c:666); with it, 96 delays
    pass and the writes complete.

 block/blk-throttle.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/block/blk-throttle.c b/block/blk-throttle.c
index 78a2c6aca5f..39f1175430c 100644
=2D-- a/block/blk-throttle.c
+++ b/block/blk-throttle.c
@@ -658,7 +658,7 @@ static int throtl_trim_iops(struct throtl_grp *tg, boo=
l rw,
 /* Trim the used slices and adjust slice start accordingly */
 static inline void throtl_trim_slice(struct throtl_grp *tg, bool rw)
 {
-	unsigned long time_elapsed;
+	unsigned long time_elapsed, now;
 	long long bytes_trim;
 	int io_trim;
=20
@@ -679,10 +679,10 @@ static inline void throtl_trim_slice(struct throtl_g=
rp *tg, bool rw)
 	 * sooner, then we need to reduce slice_end. A high bogus slice_end
 	 * is bad because it does not allow new slice to start.
 	 */
-	throtl_set_slice_end(tg, rw, jiffies + DFL_THROTL_SLICE);
+	now =3D jiffies;
+	throtl_set_slice_end(tg, rw, now + DFL_THROTL_SLICE);
=20
-	time_elapsed =3D rounddown(jiffies - tg->slice_start[rw],
-				 DFL_THROTL_SLICE);
+	time_elapsed =3D rounddown(now - tg->slice_start[rw], DFL_THROTL_SLICE);
 	/* Don't trim slice until at least 2 slices are used */
 	if (time_elapsed < DFL_THROTL_SLICE * 2)
 		return;

base-commit: f0d3edf210feb89bd99a8c27e64fb0e1a73ae1de
=2D-=20
2.54.0 (Apple Git-157)

