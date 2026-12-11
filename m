Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D63D606A31D
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 05:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cYNInCly;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+NbN1Wa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Cg7OWxfU4/MgpzklvXbDNUmp4FvvnjGtcVvKH7v1NK4=; b=cYNInCly6z5HyM
	y46yT6rCKhvsMR0rjPfD1knMLnZhoT1AHfpqYgLslNzUxFRWjpvL3CYmMEQwahgVlTk3kQAJVz8Iq
	1+7JtVDDHflVCMCyftic+zAFnebFEtZ8o5ZAWbAyfcBpsbHZcBdbRKqEZCXwHKA50oQq2M4gRfrvy
	CJo3JbK1LGK7TXmFoHdoEkFI1bRydaraPRL+FcCHdzFvPLbjB8md+KNWeaHPA0wS3sbqOnWJpdram
	rIdoyXYN6uu40+mwkbWTXzuVc9234oQdTeB1hIejcD5cAr6V/043TE3/PVajma5hdEvZzW2KhHEQ9
	rGPX1vmZ+D1J2fODljIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtAG-0000000HKPO-3k6I;
	Fri, 11 Dec 2026 05:27:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtAF-0000000HKPG-3ZWk
	for kexec@lists.infradead.org;
	Fri, 11 Dec 2026 05:27:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6A19240596;
	Fri, 11 Dec 2026 05:27:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF0971F0092B;
	Fri, 11 Dec 2026 05:27:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796966846;
	bh=Cg7OWxfU4/MgpzklvXbDNUmp4FvvnjGtcVvKH7v1NK4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d+NbN1WaLzIDZZMZ2Uy2NULQnWVLpgjNXu/Fx8eVpmjQiMudJR0Q4yCUWNb8SpwfD
	 rrwjjFB3/3iqNXJKItj81NcYfM03URU4P9nzUTxJRREc7vO+va2VCOXn9XbNS4zUbX
	 Iq+0u2ieIE8iNRg2D9wee3lRYkGZ1bKbq3ump7dBjTiXDGladAsvIj+rVeUD0sQ7mt
	 tTG+5WHdSQt1ZlqK2dLwYx5ghiZQELliFJZjwcSat05WKPg6HYNSaIAEx7NA1ITZqe
	 pA29QgOHrYPDFvQjJ483YDz3WwYQ1AqgqGWlnYbDH6L4MNwHYTP4IaTiGjSQepZ+Ge
	 +Ogq2TeGnow5w==
Message-ID: <sashiko-outbox-262601@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] memblock: keep KHO preserved memory out of free range
 walks
To: "Chris Down" <chris@chrisdown.name>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Suseendran
 Bhaskaran" <suseendranb@google.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Pasha
 Tatashin" <tatashin@kernel.org>, "Mukesh Pilaniya" <mpilaniy@redhat.com>, kexec@lists.infradead.org, kernel-team@meta.com
In-Reply-To: <21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name>
References: <21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 05:27:25 +0000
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

> After a KHO kexec, the memory that the previous kernel preserved isn't
> reserved in memblock until kho_memory_init(). Until then memblock only
> allocates MEMBLOCK_KHO_NOPRSRV memory. for_each_free_mem_range() and co
> are not constrained to that however, so code walking free memory also
> gets this listed.
>=20
> This happens for example in cma_declare_contiguous_multi(), which
> Suseendran found [0]. When the hugetlb_cma area doesn't fit in one
> range, the fallback can build it on top of preserved memory, and the
> pages are then handed out as HugeTLB or movable pages. For example with
> a 2G reservation and test_kho's test ranges:
>=20
>     hugetlb_cma: reserve 2048 MiB, up to 2048 MiB per node
>     cma: Reserved 2048 MiB in 2 ranges
>     hugetlb_cma: reserved 2048 MiB on node 0
> [ ... ]
> fallback no longer finds 2G free), and test_kho restores its data.
>=20
> Link: https://lore.kernel.org/r/20261202001946.1226273-2-suseendranb@goog=
le.com [0]
> Fixes: d59f43b57480 ("memblock: add support for scratch memory")
> Signed-off-by: Chris Down <chris@chrisdown.name>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/21a9ce57421b8b8ed19=
89300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name?part=3D1

