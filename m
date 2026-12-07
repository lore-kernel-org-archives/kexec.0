Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A85C606A334
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 21:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z7Owbmmq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJLT9U0d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:MIME-Version:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BO/TO19EwSCiIANpoHuDa6ryuXk0dTxiXsAYJZVaW90=; b=z7OwbmmqX1q/n6vcQ7ok9x0cqr
	YRoGIoNagyTsdHy6yDZ9TwUmhpo390Cp/9N4RDRcW44gmnEZ16fLVqrPa/6CZ/pYQr51ojDKrZp4q
	Ao6LImpJASp+6zMkLItrfc7T4L1hwxDa6pgvGpWb546tkEHUIAqDJFoAaXi6lkWvgzTcDZyhM5x3w
	I8SRMuv/ciWZncALuancqPgXKNiGcSo+KdvFSTtQ+8le62k68kq0IA8CaxLffk9ks0cv3SrIN8156
	3fX+ASqsBQOF/r0U494TFkNjAthkQriNFXfveXHUX1sTrQj+6AuWojCn53cvJAiUZvN4FToXHjTAm
	ree+qysA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xag0p-00000007OSg-3qQB;
	Mon, 07 Dec 2026 21:12:44 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xag0m-00000007OOt-2cmd
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 21:12:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2CAFF4385C;
	Mon,  7 Dec 2026 21:12:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59C1B1F00936;
	Mon,  7 Dec 2026 21:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677960;
	bh=BO/TO19EwSCiIANpoHuDa6ryuXk0dTxiXsAYJZVaW90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aJLT9U0daHumMCIvwakcWL3um8ZsDVy17wt1OAHghOyUGGDSOy4Y+hTYDJBrrjfsg
	 KxMkI9NoTL0JnFGKlDzoDHIB6XpPSRQ7ekgYsYZqEHi4jmoTITkmOeZ2ru16FcE8Hj
	 KR8p0Hcgu5mmYNvD7EDdVsGBbgxl0tStzxV8MiBmRKAc/UQhlzGBi+0+jpl7Uiayfi
	 sySyunaSFvIxn+0Cra8z+IDtWDi7lrR0YmFIyYPxOIsfWmJncs0Nmd2XtbmdEjG0Fl
	 CF//1lvxHfMzSWXwLfXRLYSjEARGAxT+cyKhNI+ZuAtjm/hTWSTiL4/78X8eXiSaLG
	 RBE+JxY+bvJrQ==
Message-ID: <sashiko-outbox-255124@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] crash: Restore 1M crashkernel offsets on x86 and
 report misaligned ones
To: "Chris Down" <chris@chrisdown.name>, "Andrew Morton" <akpm@linux-foundation.org>, "Baoquan
 He" <baoquan.he@linux.dev>, "Mike Rapoport" <rppt@kernel.org>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org, "H.
 Peter Anvin" <hpa@zytor.com>, kexec@lists.infradead.org, kernel-team@meta.com
In-Reply-To: <cover.1796675686.git.chris@chrisdown.name>
References: <cover.1796675686.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:12:39 +0000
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

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("Documentation: kdump: Mention that the crashkernel o..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796675686.gi=
t.chris@chrisdown.name

