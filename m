Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A0D606A322
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 15:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VI86Y666;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzCmhhZO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:From:
	Subject:Cc:To:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DysjXxasNFukZdAJDzGcpqCsbeR83kpo5mUUoku5/gw=; b=VI86Y66672srNO
	VN2UZQOzJvKyzIcEAQLdG5q4dX5gvlZPn0iPiFYRlMrj/Ld9hhkXGSX0ocQkQYfjOvfc6vN/UDhEc
	VxwzQoCPCtiOLfC1CtXQNsmmWtYQ34qXMIZC43ItcWi25zgA0NX5F2kRvW246beeUV+QFkhs17RG6
	BtVNVtjmspKqou/0VZCJmuzP9d7nuB4tv4r7eFafDRdlBya+PtjL9allFU2RqpXvrK6wllGpbLjaW
	ApKctedWaHM2fN+0/TWUWN6STRW126WniBy/wVRQGQpU087agJZXghK57uTgWw0AGTMr+Bsgbj33S
	RKmbZ8WllUQWjb0KnlxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkxg-0000000FNwl-1PYA;
	Thu, 24 Dec 2026 15:42:36 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkxe-0000000FNwE-26gU
	for kexec@lists.infradead.org;
	Thu, 24 Dec 2026 15:42:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E67D643EA1;
	Thu, 24 Dec 2026 15:42:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B14C1F000D9;
	Thu, 24 Dec 2026 15:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798126953;
	bh=DysjXxasNFukZdAJDzGcpqCsbeR83kpo5mUUoku5/gw=;
	h=Date:To:Cc:Subject:From:References:In-Reply-To;
	b=kzCmhhZO220lABWDFs3JTcvqJ49MLUYoIS0iTI/mQb9zsFEt5+XKy24SRxruoA3eK
	 1svV1/18waKub9SUSMCyK3VlVUtxUReTLN4O5STWPQOwpEg58P206Ah0YdDPDOtBn5
	 0vMaxjZ7pDz/b85pzflKHyGSrUTltxIDOxt1xiFCAUx1dKhyta/2NRjtzaYa6UI1Fk
	 zllI32T/sBmYj0bv0niLrjbpyKFCXZMUZbt/heHPA16xDTbvXhIaRfgO5zvG1h/zWv
	 qOkFox1/MdrBUrDxQeiHK4qdQlQiGDjqbuiZcKx7TRufHDN5V0CMQyz7jH8DZdwosD
	 P5UKAlAn7aAuQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 24 Dec 2026 10:42:32 -0500
Message-Id: <DNT2T2AVXTCO.1IQWTLBPUYG2C@kernel.org>
To: "Aryan Sinha" <sinha.aryan03@gmail.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <tatashin@kernel.org>,
 "Pratyush Yadav" <pratyush@kernel.org>
Cc: "Arnd Bergmann" <arnd@arndb.de>, <kexec@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] kexec: Return -EFAULT when compat kexec_load() fails to
 copy segments
From: "Pasha Tatashin" <tatashin@kernel.org>
X-Mailer: aerc 0.22.1-11-g2477b438ad1f-dirty
References: <20261224151636.33871-1-sinha.aryan03@gmail.com>
In-Reply-To: <20261224151636.33871-1-sinha.aryan03@gmail.com>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 24, 2026 at 10:15 AM EST, Aryan Sinha wrote:
> copy_from_user() function returns the number of bytes it cannot copy.
>  The compat syscall passes that value back to the userspace, so a bad seg=
ments
> pointer gives a positive return value and it looks like success.
>
> To fix this, we return -EFAULT like the code did before it was reworked, =
and like the
> native syscall does.
>
> Fixes: 5d700a0fd71d ("kexec: avoid compat_alloc_user_space")
> Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>=20

> ---
>  kernel/kexec.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/kernel/kexec.c b/kernel/kexec.c
> index 90756dc63..614af1ec9 100644
> --- a/kernel/kexec.c
> +++ b/kernel/kexec.c
> @@ -289,9 +289,10 @@ COMPAT_SYSCALL_DEFINE4(kexec_load, compat_ulong_t, e=
ntry,
>  		return -ENOMEM;
> =20
>  	for (i =3D 0; i < nr_segments; i++) {
> -		result =3D copy_from_user(&in, &segments[i], sizeof(in));
> -		if (result)
> +		if (copy_from_user(&in, &segments[i], sizeof(in))) {
> +			result =3D -EFAULT;
>  			goto fail;
> +		}
> =20
>  		ksegments[i].buf   =3D compat_ptr(in.buf);
>  		ksegments[i].bufsz =3D in.bufsz;
>
> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54

--=20
Pasha

