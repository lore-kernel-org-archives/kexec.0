Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C51DF606A31A
	for <kexec@archiver.kernel.org>; Mon, 21 Dec 2026 15:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ybwtk1wG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgTOpS/0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZBxws/4nuLYXolRkZM5YVyIWbfwU+7stnRdQPTH3FHk=; b=ybwtk1wGsFm7I39QcPeFkkAyrY
	zcHBwVpATtZ7pTU84LHyR0w5n/8xMj2P8aVtZd7QyquXvU25dgtoVbuch+GQWapCPWC+KEeBZh5l5
	PLppjsW0zduHns0IGC6cWPOwqwgnnwU3EcSeEc/T/0hbOpw8W7efY4NROVVqN0Ujx2xeEReBFSjeu
	05UME772OeyU5rL6MIINCxtfes+OUCPld4LQLCFMYafG5zASwA4w9rM1OiDZwJWbwN6BqvXNpWHtv
	8PO9sB9p51rLgtw8AqG4oT0rE8HCA6EGX6ApJRAHxSr5jKvIBOEXFbfIUssu8M0ZBCo+jZlU5fO0O
	qtF5xzLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xffRI-00000008Nb9-2iFD;
	Mon, 21 Dec 2026 15:36:40 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xffRG-00000008Naw-3Pm0
	for kexec@lists.infradead.org;
	Mon, 21 Dec 2026 15:36:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F0416609E2;
	Mon, 21 Dec 2026 15:36:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C99C1F000DA;
	Mon, 21 Dec 2026 15:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797867397;
	bh=ZBxws/4nuLYXolRkZM5YVyIWbfwU+7stnRdQPTH3FHk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dgTOpS/0bxt1qAROsyKtq3KJIqDV9WVhmJN8c7CCqze1m9yZOSmp/jRTzywXtM4v4
	 s3/QBeWso90soSHNsbnMKnE9pjOD02KapgnhoGMAneGx3k0ocXtitUu5j3wogOCTrD
	 X59bemiJRxkfvcWKm26UpOK9nj4FNulNPe0IwlehpGdjPUrAkMJYHONuPqDq/sujxa
	 M4Y736T5taMguK+mKFzXlv8kyvv/Un6pzto/haE8NmwScoffbwj7jcRJjwgXjnrFyq
	 XVrNeSxcMir4Xf+YRbl65ryWrXoVaM6Mks8zU7f4HZZZKz2vhr0YUG1h+sj6hERqx2
	 fWh9tp6Ezu5iA==
Date: Mon, 21 Dec 2026 17:36:33 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Phineas Su <pohaotw@gmail.com>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kho: use pr_warn() for non-fatal bootmem reservation
 failures
Message-ID: <aylHgRegiekkj-I2@kernel.org>
References: <20261219193734.15999-1-pohaotw@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219193734.15999-1-pohaotw@gmail.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sun, Dec 20, 2026 at 03:37:34AM +0800, Phineas Su wrote:
> With CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT=y, KHO is enabled by default
> and kho_reserve_bootmem() reserves the lowmem, global and per-node
> bootmem areas on every boot.
> 
> If any of these reservations fails, KHO is disabled and boot continues
> normally; the err_disable_kho path reports that with pr_warn(). The
> individual failure messages before it, however, use pr_err(), so the
> fallback of an optional feature shows up as a kernel error (e.g. in
> "journalctl -p err") on every boot of an affected machine.
> 
> This was seen on a 16 GiB laptop running a distribution kernel, where

Was this Ubuntu 26.04?

> crashkernel= reserves 512 MiB at 0x40000000-0x5fffffff and the lowmem
> reservation fails (messages from a v7.0-based kernel, before "scratch"
> was renamed to "bootmem"):
> 
>   KHO: Failed to reserve lowmem scratch buffer
>   KHO: Failed to reserve scratch area, disabling kexec handover
> 
> Use pr_warn() for all reservation failures in kho_reserve_bootmem() so
> that their severity matches the fallback message.
> 
> This problem was found, and the change drafted, with the help of an AI
> coding assistant (Google Antigravity) while auditing the boot log of the
> affected machine.
> 
> Signed-off-by: Phineas Su <pohaotw@gmail.com>

I queued the patch, it will appear in the liveupdate tree in the beginning
of the next cycle.

>  kernel/liveupdate/kho_core.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)

-- 
Sincerely yours,
Mike.

