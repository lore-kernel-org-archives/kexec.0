Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F775606A32C
	for <kexec@archiver.kernel.org>; Sun, 29 Nov 2026 10:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a8jLzLgY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyakO0MW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Mr64Z7Wp/UoWUrgIkf7o1iAuwzY2dg578uAAP0ejKuI=; b=a8jLzLgYpB4rbBhJo5XXL5jatt
	4EKU9dS1XSP4Z+XL/UQwKvYnSRzbhIoI3nwarl3YFF637DL2S+1rWpfQtMd1uc4czr9nfkGSC/fHz
	HZGa1dsvctLCTLg5He4UDJNTYxcLbXRfJhInqugiZEjbmuN92zJGqV0Fa4W8xuq0mmXXuF/CeVWK6
	n8QMUaWsYvc8uNN4+9AIqOqQP3sOE4QiO7G8LHVfG/KQX/9TfwnnkNdV8tnqlwJHrUymVzTAImyWi
	zjks0kYBHg/Nsy5wQlp72D4HmqhBXFio0sM+Kzv4HBbdkGxHoNbHiJT0Qmi/pc0rjIynUco5RiCso
	4145cYBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbmU-00000001nst-0INU;
	Sun, 29 Nov 2026 10:05:14 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbmT-00000001nsS-04Lx
	for kexec@lists.infradead.org;
	Sun, 29 Nov 2026 10:05:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 14B2861137;
	Sun, 29 Nov 2026 10:05:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC34F1F00896;
	Sun, 29 Nov 2026 10:05:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946711;
	bh=Mr64Z7Wp/UoWUrgIkf7o1iAuwzY2dg578uAAP0ejKuI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kyakO0MW9FQa0Lg2MvF3LD5WSeu1lA+LenfZolb6E18+9XNtbA18GV3hJFtXJDI3f
	 Zj6rLM0eHfl5Vch+Vvp+Y2jqHCeZe5Jg1K/znMJTu4rG8Mxeez+ZeioTCgJeO6p1Uh
	 YPG4Tu9nE50Ia4hvQv7ZuQCoRWmbxesmQnDcrYxU3G5j85YmotfSr+JgN7febQWxVn
	 P9ZxyNifaiQeFp+34gv/bC+EsjrXCYzIVWSDpW7OQYJWdwdTjc1Lk+amerUMc8dHVN
	 Xo+VHZsIN+Gx60FUAltWYRobQjdPO7Ll0gtDGDYQRDNYKDgRMHy17Lan1+ske2emAy
	 YCup7Bai9dC1g==
Date: Sun, 29 Nov 2026 12:05:04 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Alexander Graf <graf@amazon.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	David Matlack <dmatlack@google.com>,
	Bjorn Helgaas <bhelgaas@google.com>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org
Subject: Re: [PATCH 6/6] kho: don't reference subtree blobs as FDTs
Message-ID: <awv40OGAMkYtlFdZ@kernel.org>
References: <20261127122536.3708770-1-pratyush@kernel.org>
 <20261127122536.3708770-7-pratyush@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122536.3708770-7-pratyush@kernel.org>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 12:25:32PM +0000, Pratyush Yadav wrote:
> From: "Pratyush Yadav (Google)" <pratyush@kernel.org>
> 
> KHO started out with using FDT for all subtrees. This is why debugfs
> used "sub_fdts" as the directory name and in the code. Since then, KHO
> subtrees started also using raw C structs for serialization. Commit
> 4916ae386760 ("kho: rename fdt parameter to blob in
> kho_add/remove_subtree()") updated some of the code to match this
> reality.
> 
> Still, references to sub FDTs were left around. The data structure to
> track the blobs is still called fdt_debugfs, the list of blobs is called
> "fdt_list", and most importantly, the subdirectory holding them in
> debugfs is called "sub_fdts".
> 
> Update all this to use blob in the naming.
> 
> The only functional change is the rename of the debugfs subdirectory
> from "sub_fdts" to "sub_blobs". Everything else is a pure rename.

Without FDT 'sub' does not really have a meaning. And I feel like 'blob' is
to vague.

Maybe 'payloads'?
 
> Signed-off-by: Pratyush Yadav (Google) <pratyush@kernel.org>
> ---
>  kernel/liveupdate/kho_debugfs.c  | 50 ++++++++++++++++----------------
>  kernel/liveupdate/kho_internal.h |  4 +--
>  2 files changed, 27 insertions(+), 27 deletions(-)

-- 
Sincerely yours,
Mike.

