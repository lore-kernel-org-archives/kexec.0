Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21917606A339
	for <kexec@archiver.kernel.org>; Sun, 13 Dec 2026 18:08:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MpUrTRkj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FekEGpVA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KhxcvzbMZCVfKXYyI3IK0UREkIoo4hWVwsY1J1NGACc=; b=MpUrTRkjAIqlZ6
	WW+zrTPSn6SBfxvDSEqfmO5KFchTbXFKNe7VwoTcAivAC7IMNiEzrp8V7gA5GBLiVF0SUjoA/wsGo
	7uIBxKU681wbpyqKpJnXk05NwIB8ihMKoeOhmIk/2vtHU7u8nYC/JxjLZfumF0vnw1+XOevop3rSX
	8jwwKzHOxbHfsUbe+qj5PmAPIOajU4J3xOgVHqnTpcKloCbeFxF/q92rPSiNfGiBC2X7xKyGPaCPF
	44MJEArk+8QFqk3MCnr8/2KTWVN+rh02UrsZl45MWVpftmLCVPw88qrSLTYbNLgqW/lXcPsTxZwtL
	BDGWrYP1ulx0gl7qaC7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnzv-00000005W4k-36oD;
	Sun, 13 Dec 2026 18:08:35 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcnzf-00000005Vj7-0lb5;
	Sun, 13 Dec 2026 18:08:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8FEFA61362;
	Sun, 13 Dec 2026 18:08:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C68191F01801;
	Sun, 13 Dec 2026 18:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185298;
	bh=KhxcvzbMZCVfKXYyI3IK0UREkIoo4hWVwsY1J1NGACc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=FekEGpVAKInomOqpuaPqbUGperOWkOnuZZVR7wc2ED4A0aTiA9go+UtIYvX0HhePC
	 iE2Q9TIG3qjSjR93qqsxddin0qnOrze9d+00iyInVr0jE7d+sVrtXhYntPFOXXlMlT
	 kvU4CEiKQzk0f/kV2pucghvOa0L3LZWO7JfnNOH0pZDNN+9tIJkBMZ3ACJGz2r5Qzy
	 A4ttlTRCrR/YjJrtr7qIIJvtjdxxY7qQXM6YusckilUV5RFicemXErtJQbv0Mb2L24
	 71j7qdrBB5HDkPmxgVdD+S6ZdgntrkKeIhuKRaez0svwj99yzHCJWhA03jNbL4dMzC
	 D71na2SlC5zVA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 06/18] selftests/liveupdate: Support test definitions
 in vmtest.sh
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
In-Reply-To: <20261202003955.3607156-7-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-7-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527475.320979.10800870345717129838.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=561; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=y9XEap5AEDFkWdw9p510X51nyWjH1Eem0VScvcZYVSQ=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt8A9ryYtC2bN+IH2yxFdHq9k8djq3lZp5yh2
 L1Y4LkQ7zOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7fAAAKCRC7dyhM23N6
 3sUmD/4jzxzz8XfwMEKhCsWIqFxgPDqap/Tf8pHH2e6lbtrAQNGn3kgS2xf+a7AgH+uu31BPpaT
 ZmnEQEGjkwlNyD3DltuT/g+4KlUraCqH9l18M9KcJDYBa7uYlw3nwq78jaOF1Z6lvoHlR1sVDaX
 BBjFZk7yr7akkTGjJhPLdjKPEh/40WRhEFXr+gWe69ZdgKY8WVeeR8SaZAE1xMnam0XL+J9qdNG
 s6q5Do5BRNBq+amTDWtOAqacl+HGPVR4T+avfOVBE/nhQbzTicrzTXrRy4PVVzHpcqkeO5JxwKV
 5pcbjQz+mdyOjwNwK3pf8lIoU3VBM+TflkDI0OsGMz67HWj56Tf+kPDbvPPiCtB2PPH34XEenAM
 UP8/GbLGa4fEplWOvLlzT97biMeOpgAUU5xMrPvm9+Rea9wbeoD37m4HQFU2MkarzksXJEbd/pJ
 crueLUcJNTOhnfB2jiSMSxC7ms+yFFYCO8vD4b7SEPmOPsBErD3kGSOLwI9KLE/PjG1xmYpOEsu
 pijKslGjO4ghpcxDD9//+DGiF8nSXQMdgTaWhtSw6mRkZ3sxe3O8KpsR+jN7G5Yf8Ta+xqI+kY/
 sHBh5TJT7nOLz7JNLpl437/0nirAjjqT4QuDNFFanSvCha6A5SMBU+VbpvSQjPUTTUbRwMl4dXY
 DVkQm1Xv7rL20XA==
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 00:39:43 +0000, David Matlack <dmatlack@google.com> wrote:
> Allow a test to be described by a <test>.vmtest.sh file, which
> vmtest.sh sources. A test definition can set the test binary to run and
> the arguments to pass to it, extra QEMU arguments, the QEMU timeout, and
> a host-side check to run after the test passes in the VM. vmtest.sh
> writes the arguments to /test_args in the initrds, and init passes them
> to the test binary in both stages.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


