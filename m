Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D306606A327
	for <kexec@archiver.kernel.org>; Sun, 29 Nov 2026 19:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AbcUtD0d;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfutfnTl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=08CGRL9FfOOAeF5neVoaqLyqKTV9TuCv19Skz4yI0kw=; b=AbcUtD0dKqgmWS
	ogYo9AEDx8YYIW+gPGd4xqi5pdaRlMkzwN1qvU5jC+PUaR/HECMb/N+5G17rLLTJJIzV7qVE77VaK
	z//1r13gidYulz3Q0JRzWVvoDuGK7huv+278KgI9pvlQmK4mggOU/IgFWi4/QqV/6c73kAXU1mUaf
	rrbLp65FBv1nTXvVzie1qMqCDe2tkPQKjtQsyHHwTpLfY1+uE+bBwXE7lCrh66QJnU0L2Ae8E6msN
	pZmcyJjuyHufnpofyozw40IDspd/hTpCzX9u3OQgboqeVZXu027RDTY2aVrrRjdjNLoB4nKpSe5KK
	mE0SN6K/PuDcl4xNoRDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkh1-00000002PFs-3jY5;
	Sun, 29 Nov 2026 19:36:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkgw-00000002PEp-0ngD
	for kexec@lists.infradead.org;
	Sun, 29 Nov 2026 19:36:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 613F9618A3;
	Sun, 29 Nov 2026 19:36:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C10E61F00899;
	Sun, 29 Nov 2026 19:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795980965;
	bh=08CGRL9FfOOAeF5neVoaqLyqKTV9TuCv19Skz4yI0kw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HfutfnTlMbIZovnbgXAjwevBdIg2/GbR/CC/DBrEo7MZWYpVZh/yEqcozUwzhFxZp
	 1nztPCisR6LdWxfpxtgB18cWD3JLcGSDUo9c4ztzUmd8neOa9v7fL21h7oNiBtyKx2
	 BiucH0IGszRsui+OZ7VtuDSJ9H04Y/LIUCT4lGH+QqHbn7JAxE4hnHXJPRtVcRAe9y
	 jZ/UnUy4SJ13hPlmjhhhWEXGmE/C527dbFDOV7qvOImgY8lvJyCIBaUzsewHlF+Iv7
	 VYxfE/x+7wRbdAzTB8dWJnhBTz1Fe3RPAsIiD59y91P5SuIGFev+RLk+yAeFe9PQOL
	 wZaOAsMS7HCRQ==
From: Mike Rapoport <rppt@kernel.org>
To: pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>,
	graf@amazon.com,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: Re: [PATCH v2 0/2] kho: fixes for kho_init() failures
Date: Sun, 29 Nov 2026 21:35:58 +0200
Message-ID: <179598094813.133688.15106133797591477834.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1795835884.git.chris@chrisdown.name>
References: <cover.1795835884.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Sat, 28 Nov 2026 01:21:46 -0800, Chris Down wrote:
> When kho_init() fails on a KHO boot, its error path frees the bootmem
> areas that were inherited from the previous kernel, even though the
> running kernel was loaded into them and is still using them. The new
> kernel then oopses in kho_init() and panics.
> 
> The easiest way to get there turned out to be debugfs=off. With
> CONFIG_KEXEC_HANDOVER_DEBUGFS=y, kho_init() fails when it can't create
> its debugfs entries, so a KHO kexec into a kernel with debugfs disabled
> is enough to hit the panic. That's a bug in its own right, because it
> means KHO and LUO can't be used at all on a kernel that has debugfs
> disabled, although nothing in KHO needs debugfs any more.
> 
> [...]

Applied to next branch of liveupdate/linux.git tree, thanks!

[1/2] kho: don't release incoming bootmem areas when kho_init() fails
      commit: 0e88c65680e2d0afd0abc557d138aed52ed43593
[2/2] kho: don't fail kho_init() when debugfs is disabled
      commit: 5b8a3f8fc1e81bf5ae4c77e8b644a5e6883466a0

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: next

--
Sincerely yours,
Mike.


