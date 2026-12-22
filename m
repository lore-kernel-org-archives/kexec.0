Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D90A606A338
	for <kexec@archiver.kernel.org>; Tue, 22 Dec 2026 03:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NyS4QaMc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNdVutkh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QO5PHtJsQUrl8ns4hzzzmUhOMTFoNFnSG9rcIaK6U2Y=; b=NyS4QaMcswC465
	6TZexXeVnRLR4DGCI03++VPTJR3QumX/eGnP9VM0egRpBtFifv1ntQnNjgF/4/mnJmnV5hXu5WWpV
	jvRIAe8Ok+ByOPjeMjriiliW8z2IpcCBZMinV1vVG6fmQX4jsemKHcDBsPV4n9bZojCztf2Stmyr7
	xWyRXOkn9mPzkxxIzeSgIChw5rfeYJY5ac5V1g3VV5twdDhEP4OyImpxbEPbLLMh76TbSFtfyoyO0
	sDoV6T0VFmPX0EyWAvtk9JChWikM6qUr2hgpCkcqVuCloK9FNwe0POa0b6yUjttvSQNmSx1Q7WIxN
	Y1H3r8IZLCk5nXtjf3zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqmJ-00000009b8y-2X18;
	Tue, 22 Dec 2026 03:43:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqmI-00000009b8q-0xio
	for kexec@lists.infradead.org;
	Tue, 22 Dec 2026 03:43:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C0D58600D1;
	Tue, 22 Dec 2026 03:43:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABA891F000D9;
	Tue, 22 Dec 2026 03:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797910984;
	bh=QO5PHtJsQUrl8ns4hzzzmUhOMTFoNFnSG9rcIaK6U2Y=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=QNdVutkh4u0zuSFbsVSuk+qh+Uqerw/wMut9AO+rzf153YOHeNQhpoPsvFgC0WAL9
	 EwrtOmkNLgOqkrZrUe9PMUsRLENTWRDzYJO+LMPJIWkssIsBIZE+bppHCWUHUwYPS9
	 lDoeZJ5f2tEC9I7x4z2GeFqZ0rRdghjKRD3VAiYqM1GO625Jrl3FzDeA1Ia/pHw7qF
	 2n9ssPC9zwP0/Vr5nO9wI7/FU7fLXMZpLz5eEG6+zT+9MleqMPiAGe/9EI14fNQLVm
	 2I/11eqAecayvD+6pG8GJNQMgDjsRiZ7OX1A10NQmaVzoGfLsI1yFdG9sdm48B9Lpf
	 zYdYj3o38dvag==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 0/2] liveupdate: Check the ioctl number before reading
 the user size
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 pasha.tatashin@soleen.com, Shuah Khan <shuah@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Pasha Tatashin <tatashin@kernel.org>, linux-kselftest@vger.kernel.org, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-api@vger.kernel.org, kernel-team@meta.com
In-Reply-To: <cover.1796710977.git.chris@chrisdown.name>
References: <cover.1796710977.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 22:42:59 -0500
Message-Id: <179791097924.2593083.12834928084939828261.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=537; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=qd9x1LaNVLM7u2hbRdgUul9SC7L/ZBqpezBnavPgGVw=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKfHGxqbnyNiJUgUPQRA6j4wVhJFXCee1iX7So
 8VMnoNrFB+JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaynxxgAKCRC7dyhM23N6
 3mcqD/9EEwLLfpLv8OtRvvAk7Fu+ROiTzFU9MMVNVDqMmHH1FGyU4qENdOYS5Ivcs1FhaFZL3ta
 CaHfbJYrFcfyVATt6UzqIo0aTvpgqL08fETiOstfu5gmP20s74PWmliUH2QgAOiyxwSDhpa2ePB
 P/NXcPwpOabvgr18yWshUa6+0Z6SD1goABIxdBpYQjb2UtWxd+qI5d2O/0pVyW98nAGbDriVAkx
 rBPWR9yVNAjkLk/NRYnPtuodw86Mqnkg8eylt/wy41vinctXjpTAfvppkpPke2W73cJTcO2XqwY
 dA482nBwtHAKWZFEwBqe6U4zBBgc0AL5OCNBzXA93CWmfjQIOGb1q8CRf36ewRphpEczE/DSbhW
 xr/R/FVFkEgUSVH48iKv77V+S3niPvwVnNZlCjTGf5vXv8pS23AKvnw4ZRqfrwVzP8Izbobw/Op
 QJuIZRnzyyZBQHxoGkovqH4s3Dj5THDSTL1PfSmh6l5OFyhHcBUmXayqdhvNAy3H9PRrGzsyyyz
 gjXCu4uQGP2/AK9wk/bEaC5Yxn7cDbvceGT5IGqP9cDdlVx+37W4rhhBm7qm089hTzZvx3YhPZI
 cEAe39Bq7NYdiUgjNjugpfad7nLIDh6r7V5UzwQaNsOB05fo1CADPhkRBajhh+Q/1jSNAyX6+Yt
 QSQqbeNg3bASpRQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026 22:23:26 -0800, Chris Down <chris@chrisdown.name> wrote:
> liveupdate: Check the ioctl number before reading the user size
> 
> luo_ioctl() and luo_session_ioctl() read the size field from the
> argument before they check that the command is one of theirs. So
> another driver's command whose number falls inside their ioctl table
> fails with EFAULT instead of ENOTTY when its argument is NULL, eg.
> TCGETS on /dev/liveupdate.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


