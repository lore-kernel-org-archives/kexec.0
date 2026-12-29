Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37242606A31F
	for <kexec@archiver.kernel.org>; Tue, 29 Dec 2026 04:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jMBoHQPw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgcTqWxV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rz8150HNkfaqmgdXry1Fu+II3RqxbQCq3rBoj8xv0Eo=; b=jMBoHQPwv5f8LT
	Wz86EtDlnkkP9bWKwKZoHdmCTArTwRF+0PSFmoj3InzSoBOuaUZYzY/Vrqd5era7lsOWPRPG1nTtv
	XMXcPhQJoM9RDpDhfTJxA9inBTdt3bA2q4RkFO80Lbe7nJA2FLAJQ/UPdyue8ZA7p6fCinvqiWsek
	9ewLtUfwIXIM8BGJycAGHIPwmnDZfw7HBBSKy+RFLtAckApTOoUgjJQyUFxhN+bUxeNCU0WDnItIi
	LSCgl5wEYyP/4tMwUFoJ9LwjXxokWwjlwIU/s5jPFdEcNM/Pvi2KjE4S3H4BPKEWvTHRAwt7Op+8t
	x2YHid3UKKCjnW2NX/uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiPGt-00000003QDp-2MX4;
	Tue, 29 Dec 2026 04:57:15 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiPGr-00000003QDi-3Eul
	for kexec@lists.infradead.org;
	Tue, 29 Dec 2026 04:57:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CEAAD601E3;
	Tue, 29 Dec 2026 04:57:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F18A1F000D9;
	Tue, 29 Dec 2026 04:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798520232;
	bh=rz8150HNkfaqmgdXry1Fu+II3RqxbQCq3rBoj8xv0Eo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FgcTqWxVciv9gLfZQ144u2F4P+WRNdoNQXUGeDj+H0GvW2sp4XHiW3Bsi7NmnAo4+
	 xpr6eeQ/qBa/cmy1fbrSjqzLQARp+CKShd9G6tJtyvqCB0hmQqA3U/dFVkI3Tg0yGR
	 cW3uusZ0csQ10K9ZAjMUvachUhTOQiBEKY3g53L7tJ26H35uUhAKEItzuZAuuAuuJN
	 ssCbrihXFuhaYnX4K6vutkT57M6YIwyXN1pdP0iyG1+Dju/3qaGaNu5N9j4+YB/OkL
	 Vy69ZgBL5DpDTyf0NUkUoPfSAEsbz3MRmJjmCijAdElXQK1h4LnmwZb6a3jlhxC68q
	 SP9RUehppAaZg==
Message-ID: <sashiko-outbox-291158@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] initramfs: use exclusive end address for crashk_res in
 kexec_free_initrd()
To: "Jingyi Sun" <1045704958@qq.com>, "Alexander Viro" <viro@zeniv.linux.org.uk>, "Christian
 Brauner" <brauner@kernel.org>, "Jan Kara" <jack@suse.cz>
Cc: "Baoquan He" <bhe@redhat.com>, "Eric W . Biederman" <ebiederm@xmission.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, kexec@lists.infradead.org
In-Reply-To: <tencent_8108C5C1DBA0CDB62C9D62B83BE83657DC0A@qq.com>
References: <tencent_8108C5C1DBA0CDB62C9D62B83BE83657DC0A@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 04:57:11 +0000
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] initramfs: 32-bit crashk_end wraparound to 0 in
  kexec_free_initrd()
--

commit 9084e686a4f1d640166d667787b026c87276e079
Author: Jingyi Sun <1045704958@qq.com>

initramfs: use exclusive end address for crashk_res in kexec_free_initrd()

This commit returns early from kexec_free_initrd() when crashk_res.end is
zero and adds 1 to (unsigned long)__va(crashk_res.end) to compute an
exclusive end address for the crashkernel region.

> diff --git a/init/initramfs.c b/init/initramfs.c
> index ebddde9c8f0d9..6add7b74e625c 100644
> --- a/init/initramfs.c
> +++ b/init/initramfs.c
> @@ -669,8 +669,13 @@ void __weak __init free_initrd_mem(unsigned long sta=
rt, unsigned long end)
>  #ifdef CONFIG_CRASH_RESERVE
>  static bool __init kexec_free_initrd(void)
>  {
> -	unsigned long crashk_start =3D (unsigned long)__va(crashk_res.start);
> -	unsigned long crashk_end   =3D (unsigned long)__va(crashk_res.end);
> +	unsigned long crashk_start, crashk_end;
> +
> +	if (!crashk_res.end)
> +		return false;
> +
> +	crashk_start =3D (unsigned long)__va(crashk_res.start);
> +	crashk_end   =3D (unsigned long)__va(crashk_res.end) + 1;

[Severity: Medium]
Can adding 1 wrap crashk_end to 0 on 32-bit architectures?

On 32-bit PowerPC with PAGE_OFFSET 0xc0000000 and MEMORY_START 0, a
crashkernel reservation ending at physical 0x3fffffff (for example
crashkernel=3D256M@768M) yields (unsigned long)__va(crashk_res.end) =3D=3D
0xffffffffUL.  Adding 1 overflows 32-bit unsigned long to 0.

When crashk_end wraps to 0, initrd_start >=3D crashk_end is always true and
kexec_free_initrd() returns false.  do_populate_rootfs() then calls
free_initrd_mem(initrd_start, initrd_end), freeing pages belonging to the
reserved crashkernel region back to the page allocator.

Computing the overlap and clipped subranges in physical address space
against crashk_res.start and crashk_res.end, then deriving virtual bounds
from initrd_start, would avoid 32-bit virtual-address wraparound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_8108C5C1DBA=
0CDB62C9D62B83BE83657DC0A@qq.com?part=3D1

