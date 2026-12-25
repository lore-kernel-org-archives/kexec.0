Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E51606A31A
	for <kexec@archiver.kernel.org>; Fri, 25 Dec 2026 02:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FR3L2odm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehpXgvtt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Dvdz4vjPLu/JaFMGVKkWZt7D/Mzn4kIMGwuouha0h1I=; b=FR3L2odmE3sV4M
	zeEUM1bGmy+DlwKb7daJqy3LLdTwroO6mPNUnRq1NEbtR6c4oDZQqjjD5WQEgm3HT+u2Q4L53UO2j
	IQ5BetKM9twn1CMMfv3yT7eOV8x4qDC684MyyNz93ioH1xUHTF8vS3ifmgCn8wy/SuvApnEFH0j6B
	e3dfYAS8RFOX6IhloHLMTdXEQ8hC3LMOUqUx18RaZ/QHQXcigDrIg6QErITNP6pElyo06NLpWtxVR
	9Vg0kIxGFKA0q3ltmXM0iSdTdTqjn3kKYsxaeRzpbbL3bdk+SCFNdNduFYSo5AIcbWF7BSKmWOUm3
	JC0Eyj+ycnk0Cl0dSRmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xguh3-0000000Ftnj-0Vho;
	Fri, 25 Dec 2026 02:06:05 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xguh1-0000000FtnO-1cpc
	for kexec@lists.infradead.org;
	Fri, 25 Dec 2026 02:06:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 72F006112D;
	Fri, 25 Dec 2026 02:06:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B2721F000DD;
	Fri, 25 Dec 2026 02:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164361;
	bh=Dvdz4vjPLu/JaFMGVKkWZt7D/Mzn4kIMGwuouha0h1I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ehpXgvttk1cfuS3gFY9b/t5xEm1B4iivjuCibORdczzpJLxeW3OaIM2EoHjrEak7U
	 mwVN00c3kxNcSzbKPosk1nqKe4lAhC5lCWHNqCryGuiv8s6e9Ca2Ri9tSvT7tSeHNY
	 eDZQ0srkzwxOJ8zx9NiZXuY/E56MUZoPAaoYUvMEYaeCCNjJtCxC7y8YSYFFXi/RQS
	 w/USvnech8E1BOMD2nNzyQcMb3PpkMTtEe8Da8HQvhEWdmMtsnpRvsLINFtFlEE2lC
	 Xc+a0cRiQFWPXsUCE2yvRA74mrVUq14nVgAZx/GfqZ2VW+RQmWtZ1qcfz9IG/KP0L7
	 64gnhaLdu/DhQ==
Message-ID: <sashiko-outbox-287844@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/3] kho: read 64-bit subtree properties with
 get_unaligned()
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org, linux-mm@kvack.org, liveupdate@lists.linux.dev, conor+dt@kernel.org
In-Reply-To: <20261224222938.811248-2-tatashin@kernel.org>
References: <20261224222938.811248-1-tatashin@kernel.org>
 <20261224222938.811248-2-tatashin@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 02:06:00 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kho: missing Fixes trailers for commits introducing unaligned
  FDT loads
--

commit 37d6328e89c44f0893ebfda84c495dfc2d54e586
Author: Pasha Tatashin <tatashin@kernel.org>

> kho: read 64-bit subtree properties with get_unaligned()
>
> The FDT guarantees only four-byte alignment for property values. The
> preserved-data and blob-size properties each have a 12-byte header
> and an eight-byte value. Their values are 20 bytes apart, so one is
> always misaligned for a u64 load.
>
> A regular kexec with CONFIG_UBSAN_ALIGNMENT=3Dy reports a misaligned
> load in kho_retrieve_subtree(). The same access can fault on machines
> that require naturally aligned loads.
>
> Use get_unaligned() to read both properties and to compare the saved
> address in kho_remove_subtree().
>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>

[Severity: Low]
This fixes unaligned 64-bit FDT property loads in kho_retrieve_subtree()
and kho_remove_subtree().  Should it include Fixes tags for the commits
that introduced those dereferences?

  Fixes: c609c144b0e8 ("kexec: add KHO parsing support")
  Fixes: 8e068a286aef ("kho: update FDT dynamically for subtree addition/re=
moval")
  Fixes: 85e41392820f ("kho: persist blob size in KHO FDT")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224222938.8112=
48-1-tatashin@kernel.org?part=3D1

