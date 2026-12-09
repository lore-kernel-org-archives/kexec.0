Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C3CA606A31D
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 03:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SrHZtuhi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yuo97oGO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IyCvLgnHIxvW2C75a8WbChaP7VOnxVQQXK5QpOPYbkI=; b=SrHZtuhi5DdnH5
	G8ol+Za68E0oeXYxmMes+OFI2eJIwJhyypvpHIHoPM7fPdzlOvguZpIf1h78GJjW554EeUeA0QrMH
	WUk2fnioiSowAbAHd4aA1xgS/56k8eXuTATgl7quhAJhfh7R8eMvuYM398jlrFx5GDXGfRbIhfR5E
	2pt1VN6xXCXU06TKnlTQo5DW/yTguGWTyV3VIMi7lXjBdLbXIQvub9bJ8whqAGXQxBD1PFdh4nkw4
	Fv77VgofhP7+TdUevyg/4zPqLyGgF6HIV733eYluHj1JUuJItdCOIT5nr+RdkhtffSp0Beagoz+v0
	SH/0Lk817HVDcdPH8gHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb85E-0000000AmHh-1qsk;
	Wed, 09 Dec 2026 03:11:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb85C-0000000AmHa-2mP6
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 03:11:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CA38A61CB9;
	Wed,  9 Dec 2026 03:11:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E3EC1F00A06;
	Wed,  9 Dec 2026 03:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796785865;
	bh=IyCvLgnHIxvW2C75a8WbChaP7VOnxVQQXK5QpOPYbkI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yuo97oGONZT3pLPw9dcYOVFMTr/gmEEHFGgx6qSXljfJzcFnNxdgunL/VSwYQy0iH
	 lDyVZur1PO49XmPnPnsWzweDabZGwTHnRX8BJU26Au6rb5J01ETY6ZagV3ZYUNuR7Q
	 wOaJFRX/+4xOKMhujGmzjOVN797HQj3tjlU/Br5IoJor0A+MH7rPwkV1xusYFXOIsB
	 UGtNTJQBTJ9QpHIGNeuplb5KJjHiOUHTVTTgHSEnzM27H3xowso7fg1ZPUqUL+V0PX
	 UHGX5DkZt83jF/jZYuYuC6mjnSUa+/jbUxYKUSKzPRLqCi55nb6tc/QRm4tN3tp7r/
	 3y9IqjLNk70QQ==
Message-ID: <sashiko-outbox-257964@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
To: "Chris Down" <chris@chrisdown.name>, "Jonathan Corbet" <corbet@lwn.net>, "Mike
 Rapoport" <rppt@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, kexec@lists.infradead.org, kernel-team@meta.com
In-Reply-To: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 03:11:04 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> early_memtest() writes its patterns over the free ranges in memblock.
> After a KHO kexec that isn't safe, because the memory that the previous
> kernel preserved is not reserved in memblock until kho_memory_init(),
> and the architectures that support KHO call early_memtest() from
> setup_arch(), long before that. So with memtest=3D on the command line,
> the preserved memory is overwritten before KHO has read any of it.
>=20
> For example, on a 4G x86-64 guest, preserving a memfd through LUO and
> then kexecing with memtest=3D1 gives:
>=20
>     KHO: found kexec handover data.
>     early_memtest: # of tests: 1
>       0x0000000000100000 - 0x00000000ad800000 pattern 0000000000000000
>       [...]
>       0x000000013b400000 - 0x0000000140000000 pattern 0000000000000000
>     KHO: failed to get preserved memory map
>     WARNING: kernel/liveupdate/kexec_handover.c:1927 at kho_memory_init_e=
arly+0x53/0x170, CPU#0: swapper/0
>     BUG: kernel NULL pointer dereference, address: 0000000000000000
>     RIP: 0010:kho_bootmem_overlap+0x27/0x60
>     Kernel panic - not syncing: Attempted to kill the idle task!
>=20
> One doesn't have to ask for a memory test across a live update to get
> here, since kexec --reuse-cmdline carries memtest=3D over from the running
> kernel.
>=20
> To fix this, let's skip the test on a KHO boot.
>=20
> Fixes: d59f43b57480 ("memblock: add support for scratch memory")
> Signed-off-by: Chris Down <chris@chrisdown.name>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/c703bd46244910a2af6=
dda58277c4bb101204103.1796785170.git.chris@chrisdown.name?part=3D1

