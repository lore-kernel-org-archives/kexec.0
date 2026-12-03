Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466E2606AC5B
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 15:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aQ6Dbh+d;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJTzPVlC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A5yKQXWMwht1oU54NaFnAA+e2o/fnmLyLfGpM9SVLII=; b=aQ6Dbh+dSRk6V3
	h3ttx6so3AKwDuAW5k0t2AVmLBj+GaatlsjHvOzs1koh4OfczX/3pEyD+UFM7d4rAWpvgS1zs+Evw
	H5XfMhK8Kf2LqXALgiWn7Z2sUhEoOy6zZWOx5wB0Lqi31sRAGBIfSWQGhZ9lgs9iEb+zzqZVgpPqc
	mqdWTATdpUQoedVry6E8lCPsaPXpw6gzG345Hlu1AZh78RseqKJGg8EH1H+zkyCCL3Nmju8ddE2+3
	H2aBGFpqtKqeHIirlbAAnv/cJDEp0mSV3QUrzUymVgLL1MifmZRjNA00MQYnpE21WuUwnly+S/FaX
	IzeGRkEUSJK+93hSW6Uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8I4-0000000F2ut-3wrl;
	Thu, 03 Dec 2026 15:00:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8I3-0000000F2sE-1K1W;
	Thu, 03 Dec 2026 15:00:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6440C629F5;
	Thu,  3 Dec 2026 15:00:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B5251F00931;
	Thu,  3 Dec 2026 15:00:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310006;
	bh=A5yKQXWMwht1oU54NaFnAA+e2o/fnmLyLfGpM9SVLII=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mJTzPVlCVkopKFKE7tZu7n2xlwONKy9DGOVWJqpdX4owhi7FmVJdN+MQ4FeQLmvUf
	 CxOB3x9AuZ5weLirv2gB/eFgrc2gSvTkUIDAW5+nDdwpM6ibA5wvy1no4jP0xH314m
	 gdF4qEB/+wzNXb5Dv9kic92jV9oEEZeRR65L/QfI89S1gUPZjBTVFUHRAbJRqPrj9N
	 kn2yNia4twS/edxqFBC9mH3ZYenU5dUuJOVZ46ef3lbQIaxlyV05OYameikPjpcBTf
	 1+yo7A/FLReotR8MiAHWZ05Ux2LzndQ2Pq150MiXyZjgQkiGXTEgQIm0/fFJFzUkMl
	 74URz3MyufckQ==
From: Mike Rapoport <rppt@kernel.org>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Yao Zi <me@ziyao.cc>,
	Han Gao <gaohan@iscas.ac.cn>
Cc: Mike Rapoport <rppt@kernel.org>,
	Han Gao <rabenda.cn@gmail.com>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	kexec@lists.infradead.org
Subject: Re: (subset) [PATCH 0/5] riscv: kexec: fix kexec_file with CMA-backed segments
Date: Thu,  3 Dec 2026 16:59:53 +0200
Message-ID: <179630992111.2072530.6357324258898333104.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn>
References: <20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn>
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Fri, 23 Oct 2026 15:33:13 +0800, Han Gao wrote:
> I ran into these while doing kexec_file reboots in a loop on a Zhihe
> A210 board. Things mostly worked, but every few rounds the next kernel
> would hang or purgatory would spin, depending on where the segments and
> the DTB happened to land. Most of it goes back to segments now being
> allocated from CMA, which exposed a few assumptions that no longer hold.
> They are separate bugs, so each one gets its own patch.
> 
> [...]

I'm taking kexec fixes via the kexec tree, they are relevant for !riscv too.

Applied to kexec-7.5 branch of liveupdate/linux.git tree, thanks!

[3/5] kexec_file: Honor the segment alignment for CMA allocations
      commit: 36a58e95fd36c4cf6b052210df5c7c20cb045b8f
[4/5] kexec_core: Clear the unused part of CMA segments
      commit: f37797b0fc77d9813bf935495bd5d9c025f54b9f

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: kexec-7.5

--
Sincerely yours,
Mike.


