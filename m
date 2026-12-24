Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4C9606A33C
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 11:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bbDmLhMb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nU69CWSl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PCnMXDKjF1n7ZobIsRpnyOfKd3idOanNUK9xBFfKlpI=; b=bbDmLhMbDis+sf
	iQFAMCPw+lVtqfU9dl1GhFBv0H4DmefwX/1fAy+jzSza7Cef1/hWn97tTOwgJgVoosw7YFswX5ZFT
	gZ/D41l86+FeC3jZnhPWg4JXUV/748Mxp3w8OaQuNPS/7pHqEu5aC98kaZ5A6jLOmuqHR+Pieea1b
	oYbzVgL8BLnI1tO14ZLewhcLXYmEOV4onN2NlAEwMiQfn4E6c17MtDmdjteCnqq53n7jQsfCTebDA
	Swk/24S1r2tjdIUjiJ4hZSRalbX32cEM9oKQFT0aiCSU9P7V+IDzj2rlt5hBUBAAUhEyXw6xam+Mc
	TQmmokE+V6xI48qwOkGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghGx-0000000F0lg-3Gfp;
	Thu, 24 Dec 2026 11:46:15 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghGw-0000000F0l8-2o4h
	for kexec@lists.infradead.org;
	Thu, 24 Dec 2026 11:46:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 21D61601F1;
	Thu, 24 Dec 2026 11:46:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF51B1F000DA;
	Thu, 24 Dec 2026 11:46:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798112773;
	bh=PCnMXDKjF1n7ZobIsRpnyOfKd3idOanNUK9xBFfKlpI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=nU69CWSlTQEyS5Wfs4zUmuDtA1cu8f0ZrMSY5J+jPFfRUpghq2oT5GdNAcvUlOgDc
	 cB4lvlE+GrGyAvmgcv2Ul2nl8SyCObtPn5fPWfKZJ/cHNyruHevbFpES3kU6RK1LLQ
	 HL9YO480PjLO4sCh8Tx4LoLebTl5AAgFfi3inUby6a3uCCYYDDWceFNznAz6clN8K9
	 kEMOe41hXjh8Z7oxHWvXPBY+iS12hKPtODM1A5F1EA/NIECKyf+G1vFPMyeRNct9w5
	 CEOWo5oQHeSeURE5K+Sa+gCGY1lk8hCW+IrAspiGGkZJy76kmNupVijvPrHKOvjvHl
	 TS4NFG9qhLBVw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 03/18] selftests/liveupdate: Add tests for preserve
 and retrieve user argument
From: Mike Rapoport <rppt@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, Alexander Graf <graf@amazon.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Christian Brauner <brauner@kernel.org>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jonathan Corbet <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>
In-Reply-To: <20261123233924.3970932-4-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-4-dmatlack@google.com>
Date: Thu, 24 Dec 2026 13:45:59 +0200
Message-Id: <179811275979.3033804.6488676130386092791.b4-review@b4>
X-Mailer: b4 0.16.1-dev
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

> Verify the user argument support in LIVEUPDATE_SESSION_PRESERVE_FD and
> LIVEUPDATE_SESSION_RETRIEVE_FD. Add luo_session_preserve_fd_arg() and
> luo_session_retrieve_fd_arg() helpers to libliveupdate so tests can pass
> a handler-specific argument.
> 
> Add a preserve_memfd_with_arg test case to verify that memfd
> preservation rejects a non-zero argument with -EOPNOTSUPP, accepts an
> explicit zero argument, and remains compatible with callers passing the
> legacy struct size up to the token field.
 
Maybe add a test for E2BIG as well?

-- 
Sincerely yours,
Mike.


