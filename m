Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82115606A685
	for <kexec@archiver.kernel.org>; Thu, 31 Dec 2026 18:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bXLk+1/T;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhPtmpN5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wcYwwR+hn3uCtAqOIU/Bd4WoxZi3TSKpQz6CEGGD3Xc=; b=bXLk+1/TApBtKB
	qlfml3I/W5iQKbfc3GRoFKYr8NLh0y83ZgexnkLY/fNUL6PpajomSufWt5nob8ukHGn1RJj0yOuCU
	98kAtX9ybHfF/3T76JdJQh5wFpX8r1Fw8s77gguzzBdwE4h+bP69wf9gaevX50lU9uUXL+T72XZ8t
	mUiBW5v+iC4HMF+BIWye79SKByd1elRNtg32k+iwXZmlTKyBWoDNt/AR/8coZg0NW3U5yfviU1i1d
	NFNG4TqQ5cz5unPiqz8QkaVvAjchFgKv4UC++OCLg2UKC8xzS+B7eDHbMVIEb15zNslnlwLF1x1pf
	Zt1d6x6ohho+gX6TvWPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjLHj-00000000QYN-3mn9;
	Thu, 31 Dec 2026 18:53:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjLHg-00000000QXf-2Udd
	for kexec@lists.infradead.org;
	Thu, 31 Dec 2026 18:53:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5AD2E4469C;
	Thu, 31 Dec 2026 18:53:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1D1C1F000C4;
	Thu, 31 Dec 2026 18:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798743236;
	bh=wcYwwR+hn3uCtAqOIU/Bd4WoxZi3TSKpQz6CEGGD3Xc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hhPtmpN5/pongwT7VjMnvFHHNzo9pbgxKDYw95q1743xQZtG8veZSTHQsJvnk1s08
	 4pDcwNrf3nzKFFXJtj/ehdbHOfP85QyVgtpJvDZYNdibFU1TQPfRzgdefiuGsWy+MR
	 J8xB/jOpJL0Tb/aWF5aSH+cd8wj5CYcfg/veB+VNV/Cl3hJEGuf7VqQrU5J2Q/kTbH
	 vYTSqrKwKmsKkdzK6AnVRvibW8P4jotQ54YGsjFg+546sm/9ypULDgKYxG+LtRV9j/
	 S+/BncWMEQBETqPvWcojqF7LGUgQjnxGpCh1kN43Oi4qXq6zrK0578/I3jlSqLvAqm
	 91Ixfv/YB79OQ==
Message-ID: <sashiko-outbox-294160@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] mm/memblock: use get_unaligned() for kho memory
 reservations
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org, linux-mm@kvack.org, liveupdate@lists.linux.dev, conor+dt@kernel.org
In-Reply-To: <20261230185325.3308678-3-tatashin@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-3-tatashin@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 18:53:55 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/memblock: missing Fixes trailer for reserve_mem_kho_revive()
  bug fix
--

commit 2389556a648115cac4e76891d5fcada9810d9855
Author: Pasha Tatashin <tatashin@kernel.org>

> mm/memblock: use get_unaligned() for kho memory reservations
>
> reserve_mem_kho_revive() reads the start and size of a reservation
> through phys_addr_t pointers. The two FDT properties are only
> four-byte aligned, even when the reserved memory is page aligned.
>
> With CONFIG_UBSAN_ALIGNMENT=3Dy, a kexec with reserve_mem=3D12M:4096:oops
> reports a misaligned load of start. With reserve_mem=3D4M:4096:log the
> shorter node name changes the layout and the load of size is
> misaligned instead.
>
> Read both values with get_unaligned() after checking the property
> lengths. Use the local copies for validation, diagnostics and
> reservation.
>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

[Severity: Low]
This fixes a misaligned-load bug in reserve_mem_kho_revive().  Should
this include:

  Fixes: f99230780211 ("memblock: add KHO support for reserve_mem")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230185325.3308=
678-1-tatashin@kernel.org?part=3D2

