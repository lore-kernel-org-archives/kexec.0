Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114E8606A31C
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 19:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KJZ0VB14;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d97Jt8Pz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/SFWV/EtRetYWrNnpNEH7FnHanF0b3HWMkqbEX1G0pI=; b=KJZ0VB14rDH3NJo3GdQ7sLTak6
	0y57GV6nc2kS35pDtzKxotNHTX5S7UWDpkae8Zw+ICXaQa9aj11rQnG7O/SCM0HkdkoQEqMVZXt+H
	i+vGojay2Ruf/NP5Hxu+Rr74najVzBsiY9X7P8Jes/sZMjCOgh5P58LwXuO6D+COQmZYvYSin6Ujr
	KdaRpIAsS540ZiD4gzLrvdqvnYlZg/z14hKEe/mMnToaBjwrDovwI0dIFwTITJ+g2dz6vXMntEsiR
	o7b7DDnju2dbD3tlUcGIHcQhxMEvSiCUnYDmGNxFhqaJFkNloqZ0rUh0CrB0gjNtcAMG7SGUmKEBR
	L5YJuXWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeU7-0000000757e-2al3;
	Mon, 07 Dec 2026 19:34:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeU6-0000000757N-1kM2
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 19:34:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2E9AF40987;
	Mon,  7 Dec 2026 19:34:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 646FD1F00936;
	Mon,  7 Dec 2026 19:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672090;
	bh=/SFWV/EtRetYWrNnpNEH7FnHanF0b3HWMkqbEX1G0pI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d97Jt8PzI374aA+MIVvbJczfjQrH0qZFvAveMk4yztJjwYG/vXNjWx+3hRuEtozLA
	 rmvkdCVq+S2X6iO+o0G0peuhK3IqeA1jkbXefidVGb6VFgMnW3PJ7DGnBGg3uy1kAi
	 jnNgZw2Nl0/wEASHQmh+RgdUE5hyDC5/OqVOE08JHfrWtsn1N8aZOrEJDKM3glPzBN
	 CXgkdMp2lPBBfHry4z0KP+bHhZjyYVi76314bFR/gcbVcLcUtvIlVQu58hsg6TPiJa
	 DjWuaxqNQ3i2Ni7ezL3FlMvq5qnLtZKns6v/+1ZxW46FJcPliD5kGuHcyFGEX05NeY
	 toBtgkLlWDsNQ==
Message-ID: <sashiko-outbox-254898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/8] s390/kexec: Pass crashkernel CMA ranges to the
 kdump kernel
To: "Mikhail Zaslonko" <zaslonko@linux.ibm.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>
Cc: "Ilya Leoshkevich" <iii@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Dave Young" <ruirui.yang@linux.dev>, "Jiri
 Bohac" <jbohac@suse.cz>, "Jonathan Corbet" <corbet@lwn.net>, "Usama Arif" <usama.arif@linux.dev>, linux-s390@vger.kernel.org, kexec@lists.infradead.org
In-Reply-To: <20261207175424.3406224-4-zaslonko@linux.ibm.com>
References: <20261207175424.3406224-1-zaslonko@linux.ibm.com>
 <20261207175424.3406224-4-zaslonko@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:34:48 +0000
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] s390/kexec: commit message cites deprecated
  kexec_crash_cma_ranges sysfs path
--

commit eeee3c24e40da9cf1561a3882a4aa086c1e49404
Author: Mikhail Zaslonko <zaslonko@linux.ibm.com>

s390/kexec: Pass crashkernel CMA ranges to the kdump kernel

This commit stores sorted crashkernel CMA ranges in the kdump kernel
parmarea during kexec_file_load().

> The kdump kernel expects the ranges in ascending order. The generic code
> does not guarantee that, as reused hugetlb CMA ranges are added before
> dedicated ones. Sort a copy of the ranges, so the order in
> /sys/kernel/kexec_crash_cma_ranges does not change.
>
> For kexec_load(), kexec-tools would have to fill in the ranges. It can
> read them from /sys/kernel/kexec_crash_cma_ranges and has to sort them.

[Severity: Low]
Should this reference /sys/kernel/kexec/crash_cma_ranges instead of
/sys/kernel/kexec_crash_cma_ranges?

Documentation/ABI/obsolete/sysfs-kernel-kexec-kdump marks
/sys/kernel/kexec_crash_cma_ranges obsolete (for removal after 2028),
and kernel/kexec_core.c only creates it as a compatibility symlink.
Pointing kexec-tools at the current path avoids relying on it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207175424.3406=
224-1-zaslonko@linux.ibm.com?part=3D3

