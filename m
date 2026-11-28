Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA116606A327
	for <kexec@archiver.kernel.org>; Sat, 28 Nov 2026 12:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1n3dFeXY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B2jtjq41
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P07NYggygzE3fwpHc2SRwsiITr8AGaV5Klw6Eg5mBoo=; b=1n3dFeXY0JuQAqq6Mw+ObV2gGl
	j6ZttbR+P/smzoSyTBRPGh07XpJ3D/ntL9nNsALUqBi1qFrbnXGr2HJcAkTRfn+En3RRyG9GsaRDb
	EUnbKvbLGh2HLJ1tsetrV1dyneJd0X9t0FgFqDMLcP5JzVqVcpa8CUP9Yy7Oo+s8MDwZRch1+xHi1
	XvLCLRwKFUA2z6OUJ8z+meoutKmkuO7xNlp3r9Ik+C9lA+m1OzbhEfgvxQ7DNW4KUCfSm2vsF84Sp
	tkDRW0fqilvyzTdoQfjZl2N7wvPN5IwfM69C//dqbNzXXyiZqoQm/rhplhLfRBfQ3kJLyx34ahLD2
	BchjX7vA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXHVn-00000000kkJ-2qrP;
	Sat, 28 Nov 2026 12:26:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXHVm-00000000kjT-1czc
	for kexec@lists.infradead.org;
	Sat, 28 Nov 2026 12:26:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A552B43BEF;
	Sat, 28 Nov 2026 12:26:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2ACA1F00923;
	Sat, 28 Nov 2026 12:26:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795868797;
	bh=P07NYggygzE3fwpHc2SRwsiITr8AGaV5Klw6Eg5mBoo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B2jtjq41oBH/GEDc66gvlfEwE9LwsffXvoOfW966WeVWxRWdgOds9Pq7TkjilGPNG
	 2dsXcUqE5fDgrApZ9cr9mv6045Y30o5g3HKoJbgcF1x1xQwIQGrXpg8RAr2pwQvUhk
	 B9dvOg4L7gp8s+ETmLsPF4E5gpD7i2b7nD1i92qycUxrSJUEbNQKhxi6zag8TcLOSi
	 oD15b1REK3PudqwJjmh6CzFSKlMHCSQmsrgawEel7R1sTOaNcaSRF57Y/RwjIgysNG
	 OwPb7ZxyEY7dsx+XGPnq1gu5vEfGPzOWdOeXep+0DaJ7XtItrGrfhHcEV55EW5LxnI
	 FLks1/5v8vc9g==
Message-ID: <sashiko-outbox-238690@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] kho: don't reference subtree blobs as FDTs
To: "Pratyush Yadav" <pratyush@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Alexander Graf" <graf@amazon.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "David Matlack" <dmatlack@google.com>, "Bjorn
 Helgaas" <bhelgaas@google.com>
Cc: kexec@lists.infradead.org, linux-mm@kvack.org, linux-pci@vger.kernel.org
In-Reply-To: <20261127122536.3708770-7-pratyush@kernel.org>
References: <20261127122536.3708770-1-pratyush@kernel.org>
 <20261127122536.3708770-7-pratyush@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 12:26:36 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kho: stale sub_fdts debugfs path in kho_add_subtree() kernel-doc
  and kho.rst
--

commit 4fb09c13a16f68cfb66608af6d8973645ca988e6
Author: Pratyush Yadav (Google) <pratyush@kernel.org>

kho: don't reference subtree blobs as FDTs

This commit renames KHO debugfs subtree tracking structures, fields, and
the debugfs directory from "sub_fdts" / "fdt" to "sub_blobs" / "blob".

> diff --git a/kernel/liveupdate/kho_debugfs.c b/kernel/liveupdate/kho_debu=
gfs.c
> index 8d04368c19789..1580e1a27566e 100644
> --- a/kernel/liveupdate/kho_debugfs.c
> +++ b/kernel/liveupdate/kho_debugfs.c

[ ... ]

> @@ -131,16 +131,16 @@ __init void kho_in_debugfs_init(struct kho_debugfs =
*dbg, const void *fdt)
> =20
>  __init int kho_out_debugfs_init(struct kho_debugfs *dbg)
>  {
> -	struct dentry *dir, *f, *sub_fdt_dir;
> +	struct dentry *dir, *f, *sub_blob_dir;
> =20
> -	INIT_LIST_HEAD(&dbg->fdt_list);
> +	INIT_LIST_HEAD(&dbg->blob_list);
> =20
>  	dir =3D debugfs_create_dir("out", debugfs_root);
>  	if (IS_ERR(dir))
>  		return -ENOMEM;
> =20
> -	sub_fdt_dir =3D debugfs_create_dir("sub_fdts", dir);
> -	if (IS_ERR(sub_fdt_dir))
> +	sub_blob_dir =3D debugfs_create_dir("sub_blobs", dir);
> +	if (IS_ERR(sub_blob_dir))
>  		goto err_rmdir;

[Severity: Low]
Should the kernel-doc comment for kho_add_subtree() in
kernel/liveupdate/kho_core.c and the debugfs path in
Documentation/admin-guide/mm/kho.rst also be updated from
/sys/kernel/debug/kho/out/sub_fdts/ to
/sys/kernel/debug/kho/out/sub_blobs/?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261127122536.3708=
770-1-pratyush@kernel.org?part=3D6

