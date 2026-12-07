Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91505606A330
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 15:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OI89Chgi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/MKB07D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OFk+KRsvO8ZIZj6EYUgAtMDLKj5swAW1gHvqqGN5+2c=; b=OI89Chgi3f2v8D
	BnWtqA4fRie7QAljru81PXQ5lFJWWKnvjDrd3yPaXPkvuiP7Kgnu6COGYjnOpDe/Nq6EgLvEbOnJk
	d11crRy4VbodEGkZ+d8JZ0x5bUeSSQyDnXZjXJ/XE8Jmfc4OyMxcPrFVmoLxHHPwLxvjK824jy4+m
	bxtUEm0Kuo9Jt3qu2zEwfYGOL+pbkpxXyoUolUcCEQvuNgsLSD2lmT5fyLL64LFlkew7UmGBjLAjx
	8Bp6AnmXmNCzVUSCJNoG047GRER4enCFRGsxSZohhYKH/pVPcWy/jyRGVfDJblVut5BCAlZ2jZnuH
	/4N0296tx8egkZJK1Rrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xab7e-00000006KR7-2BTA;
	Mon, 07 Dec 2026 15:59:26 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xab7c-00000006KQv-3rz8
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 15:59:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5F7D445357;
	Mon,  7 Dec 2026 15:59:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F6371F0093B;
	Mon,  7 Dec 2026 15:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796659164;
	bh=OFk+KRsvO8ZIZj6EYUgAtMDLKj5swAW1gHvqqGN5+2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P/MKB07DdtOBPe/Cw0TRTLUeINT5KfEx1CMathWr3daks8TiixjW2daug3EENoyrU
	 1319wFlhYlyOyuJIS47CyKJQ4mkOhsUYeWjH+RCLuiZ05B3+K6w3x2OSoldPK/NFxz
	 P9G0xE7D94pN8YYD2PxknXSjUCVWjwJxcNWFd4jDsIjIkbpirlE9C7jwvgJ+tl6+8L
	 U5o+Lu//ffhq+uaGJG+9y7K3ljsuCXDNemCwqUYG0R2B2AhWzTuuuj8vwvf07N9IUa
	 DJ41IDAQ+3FVyrS8NFcJgBJ+WGjy+sagerLcXwBRX557ubuoHTUNFKbQMy+B1Yo8fj
	 LkFojELTiokbg==
From: Mike Rapoport <rppt@kernel.org>
To: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	pratyush@kernel.org,
	Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Subject: Re: [PATCH] MAINTAINERS: update Pasha Tatashin's email address
Date: Mon,  7 Dec 2026 17:59:18 +0200
Message-ID: <179665914819.3555821.10367942906587836246.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203214140.906970-1-tatashin@kernel.org>
References: <20261203214140.906970-1-tatashin@kernel.org>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Thu, 03 Dec 2026 16:41:40 -0500, Pasha Tatashin wrote:
> Sending larger patch series through Gmail SMTP has been running into
> rate-limiting and delivery problems.
> 
> Update my email address in MAINTAINERS from pasha.tatashin@soleen.com
> to tatashin@kernel.org.
> 
> 
> [...]

Applied to all branch of liveupdate/linux.git tree, thanks!

[1/1] MAINTAINERS: update Pasha Tatashin's email address
      commit: 8c7fcdaa1f2b6106280afa6935956e697e2a284e

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: all

--
Sincerely yours,
Mike.


