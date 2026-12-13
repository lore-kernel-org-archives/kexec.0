Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3329E606A6BC
	for <kexec@archiver.kernel.org>; Sun, 13 Dec 2026 18:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zVBMWicX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQBETEf4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pJ4QNc8KbUjrGNa/OZG++rCvyv5+s9Yiwt28fhz5Y2M=; b=zVBMWicXr6Vg/X
	9K2o2KyinJhp2C/VekBz3jcK07orQeJ4j61mGoFTxkfsmU0mlgZD4gGvAsixULpDmFthy3hEcxybY
	4jxh0CcnZnwZw0lQynrrSChv1BUBNuCejvBel8qMB6vZ8lNjzsQ2xkvroYdufiynbG48FFe2Dl5d+
	2bgzabEMw4l+g66DFHut25gWFGY0NekUmgqG2YLpRCirSNhUPfzn0/lNeFe16Y8dY9RPKDkYUdRPq
	omkLwIdtka5bMXxmtWabzNy/n63ORGdFkQixPxNLmrrMhXdteKQC5AmjGKZGLPj4CaXkrFAGk1m20
	KwtFwjK/89cE9nr+kiEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnzl-00000005VrU-3RgI;
	Sun, 13 Dec 2026 18:08:25 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnzb-00000005Ver-2ixt;
	Sun, 13 Dec 2026 18:08:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1A81A60DEC;
	Sun, 13 Dec 2026 18:08:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 319D01F01562;
	Sun, 13 Dec 2026 18:08:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185294;
	bh=pJ4QNc8KbUjrGNa/OZG++rCvyv5+s9Yiwt28fhz5Y2M=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=iQBETEf4xOx1eWSgZaRDbqCKLMfn63zAtu897OP6Tbc8HRwUuqEQRrv5GfQy310PL
	 yhRkoVoWcgxke4lCJNrZ3v3xh6z0vwI4+LRZrqinlLJLb9c9adnWJvYNZXa8e7n/CS
	 z810ymS0m0h4YrAG6Y88NiDTLGsbfCAtWDPsfct9N6t+McNcYFLm4DLFCcaQKCsOSP
	 zNpbNjBUIIRjnRCoqTYJX7VdVjqqBJMjsjPIWNO8H4rY89NO8HeyxNV3+3d8wmrsaa
	 CrzKY7xbsAMkgd+E5kCA3BqTuHeiw5112B/spuaSlX0Rh9aQtRnPm67G30DBg+zeMM
	 ykgb+qW1e+VVg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 04/18] selftests/liveupdate: Support building the kexec
 tests against nolibc
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261202003955.3607156-5-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-5-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527473.320979.8624066861738260181.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2308; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=nXgT0GqDJZuP64XgAbFmqTcLlMnFiMOAZEOWz5sbUxY=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt7/FUdSnKZlvXMxQAkS4DKGJu1rJt+C9mhJ8
 jX2pc2SnaOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7e/wAKCRC7dyhM23N6
 3mymD/9du+WQQqUSs6SEmyFKNTvT0YnKbuTdpc0A2sE+kEkw75R+G0/gdPEAineuYYappR3LPRd
 oWB8vXWSFude85mxstmI8lu30ReNnw5/NXnw5pMTlPmFY3i3rIfIsjmn17da8RiVx7gAZOBOOj5
 5QXLKnxhKF/o5engH6qxyarPmC0Og9bpsvZ06g9AjUEXJETfPukLBIf+E72wemQEl6YRmkrDCRI
 I8wn0I6lLdpR85vK45D7SzxJsdy/L0OzCtEKSJ5PTcd3AeOnDI9tlCLGpxoZF3APh9XckQAl7gE
 J5rMCLudTXfRlxDv+736XF5pYxABpQTRYSmTj5APK6/MI9FBZsglVQLqoBrXNIApu7MuLSsDXq6
 mMICYtigYTTCSsmW3AIvEf/2gOid/NH2wOof3GMvqBndr+HnAFXo2p28w9T9XfWfEMzVyIyy8aa
 2iAKT96P5dR7AwmL0Gs7L0EoO8o1o+WcJiD1TDqXt6G1Xhf1HaLsurm3I8aZJ5TeOewG5LsqnGS
 svXp89CDkk1ge2YgsEI4xsbHBhCzqeggzj0Po2VP7MnZPXo0mY6MPgPII7+tchY5LiOPxhlc20K
 D9fLDDGyberWol2C389P8yrJAZExPAXSH/DwWKV0cL3YPheqBr8ZY08m4JoSfY9I6mMJnqxYYjo
 1UuyF+tydLZ0dPQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add a NOLIBC=1 mode to the liveupdate selftests Makefile, which builds
> the tests that run across kexec, and the init process that runs them in
> vmtest.sh's VMs, as static binaries against nolibc.
> 
> vmtest.sh builds these binaries with its own compiler invocations
> today, and this mode will let it use the Makefile instead. The
> liveupdate test is not built in this mode since it uses the kselftest
> harness, which requires libc. make clean removes the binaries of both
> modes.
> 
> Fix two warnings in init.c that show up now that it is built with -Wall:
> an unused variable, and status possibly being used uninitialized if
> waitpid() fails.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>
> ---
>  tools/testing/selftests/liveupdate/Makefile | 13 +++++++++++++
>  tools/testing/selftests/liveupdate/init.c   |  4 ++--
>  2 files changed, 15 insertions(+), 2 deletions(-)
>
> diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
> index 31517a07f531..df0567e8ca15 100644
> --- a/tools/testing/selftests/liveupdate/Makefile
> +++ b/tools/testing/selftests/liveupdate/Makefile
> @@ -1,6 +1,13 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  
> +# With NOLIBC=1, build the tests that run across kexec, and the init process
> +# that runs them, as static binaries against nolibc. vmtest.sh uses this to
> +# build the initrds for its VMs.
> +ifeq ($(NOLIBC),)
>  TEST_GEN_PROGS += liveupdate
> +else
> +TEST_GEN_FILES += init
> +endif
>  
>  TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
>  TEST_GEN_PROGS_EXTENDED += luo_multi_session
> @@ -12,6 +19,9 @@ TEST_FILES += do_kexec.sh
>  include ../lib.mk
>  include lib/libliveupdate.mk
>  
> +ifneq ($(NOLIBC),)
> +CFLAGS += -static -nostdlib -nostdinc -I$(top_srcdir)/tools/include/nolibc
> +endif

my agent tells me:
- On Debian gcc disables -fstack-protector-strong by default, so this works locally.
- On distros where GCC enables -fstack-protector-strong by default (e.g., Ubuntu), compiling init.c without -fno-stack-protector emits movq %fs:40, %rax on x86_64 to read the TLS stack canary. Because nolibc does not set up %fs, init will immediately segfault and panic the guest VM.

So, please add -fno-stack-protector.

-- 
Pasha


