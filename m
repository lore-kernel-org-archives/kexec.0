Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1393606A689
	for <kexec@archiver.kernel.org>; Thu, 31 Dec 2026 14:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jFCek+f6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hi57F6xo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0zEMhi3TWWfrV9Rmtsbc0SotgHNKyKzqJisle4mvUw0=; b=jFCek+f6WaF6WG3lTKvmq/doir
	Pz+8FRWILu20pL3R9HbT/kZWVOHIevfti4rgiiJ8w65PVHthAmTvicv7DrMv6bg5t9SKpiOOCpCfJ
	WiIZn92ht88R7x9dqCtAN+pJidwrSirSaKcSsQ8IWgGmZS12h7PsOZPkr4aB3ylkYCqBV7+Ytcvzg
	lCGu1bIOphJxmc6DKRCleFeY6vIIT1Ej7C4g4G/7eEiVw9x3nrr4iXbjlEfFYnO1kJ2RNtgnxXcfQ
	Vht06A9+MheTb+57s9U+YcSO+4RvgkMk/+1XI1TVJIEjt58uX37yQMzcgDRfXS27lGcFVr9d+Ynyb
	HD0jAwiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGrT-00000000AZz-3uxL;
	Thu, 31 Dec 2026 14:10:35 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGrS-00000000AZp-2F3D
	for kexec@lists.infradead.org;
	Thu, 31 Dec 2026 14:10:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3B6AC43C13;
	Thu, 31 Dec 2026 14:10:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6272A1F000DC;
	Thu, 31 Dec 2026 14:10:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798726234;
	bh=0zEMhi3TWWfrV9Rmtsbc0SotgHNKyKzqJisle4mvUw0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hi57F6xo6HZhbjHx/cnC5JLrDGoQNXOMtI+k1aaAB/CKyw7V3h2i+caGD/GGf8EXB
	 2coU0130MPF6Atc736vvIV14yZODntJmWWtGdfo+in4bcyb2HZwnrBe1SzbvMgTKqr
	 5sU8kKohOYox+GT2LXJqfarDI0zhAZMzxzhXgx/J+Ji315clbN+YZK/yNB9vKNjSp1
	 C5nvv69LPGW2LhA0+yB0M5y5V61EK3ip4HnOsRyiMPA0w5CIaKgD/gpAARCkd5Tfhe
	 qoyOBu9HGGOI8y+t9CDjBfECscTU50bIppPBDC3W2gXZjL9NHoiOeTywWSw1H2xEQH
	 1Bn9eT+Qyd7Ng==
Date: Thu, 31 Dec 2026 08:10:28 -0600
From: Rob Herring <robh@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org,
	rppt@kernel.org, saravanak@kernel.org, devicetree@vger.kernel.org,
	graf@amazon.com, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: Re: [PATCH v2 1/3] kho: read 64-bit subtree properties with
 get_unaligned()
Message-ID: <20261231141028.GA358042-robh@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-2-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230185325.3308678-2-tatashin@kernel.org>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 01:53:23PM -0500, Pasha Tatashin wrote:
> The FDT guarantees only four-byte alignment for property values. The
> preserved-data and blob-size properties each have a 12-byte header
> and an eight-byte value. Their values are 20 bytes apart, so one is
> always misaligned for a u64 load.
> 
> A regular kexec with CONFIG_UBSAN_ALIGNMENT=y reports a misaligned
> load in kho_retrieve_subtree(). The same access can fault on machines
> that require naturally aligned loads.
> 
> Use get_unaligned() to read both properties and to compare the saved
> address in kho_remove_subtree().

Sigh. Perhaps I should have pushed back harder on letting this be LE 
instead of BE like standard DT. Then all the standard access functions 
which deal with alignment and endianness would just work.

Rob

